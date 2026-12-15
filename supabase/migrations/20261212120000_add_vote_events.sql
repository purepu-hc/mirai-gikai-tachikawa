-- ----------------------------------------
-- 採決と議員単位の賛否（立川市版）
-- 設計: docs/20261212_1200_議員単位の賛否.md
--   （Project資料「地方版みらい議会 共通DB設計のたたき台 v0.1」に合わせる）
--
-- 方針
-- - 賛否は議案ではなく「採決」（vote_events）にぶら下げる
-- - 会派単位の賛否（group_votes）は原典の形のまま残し、議員単位（member_votes）には
--   どうやって議員の賛否にしたか（basis）を必ず付ける
-- - 既存の faction_stances（議案ページの「会派の賛否」）はそのまま残す
-- - 回数・スコアなど、議員を比べるための列は作らない
-- - RLS は有効にし、ポリシーは定義しない（アクセスは Service Role 経由）
-- ----------------------------------------

-- 議員の表決: 賛成・反対・棄権・欠席・退席・除斥・議長（表決に加わらない）
CREATE TYPE vote_option_enum AS ENUM (
    'for', 'against', 'abstain', 'absent', 'left', 'excluded', 'chair'
);

-- 会派の表決（会派の中で分かれたときは split）
CREATE TYPE group_vote_option_enum AS ENUM (
    'for', 'against', 'abstain', 'absent', 'left', 'split'
);

-- 議員の賛否の根拠
-- recorded_individual      : 原典に議員ごとの記録がある（記名投票・電子採決など）
-- individual_mark          : 会派の表の中に、その議員だけの記号がある（例: 退席の「－」）
-- group_expanded           : 会派の欄（結合セル）を所属議員に展開した
-- inferred_from_membership : 会派の賛否と所属の履歴から推定した
-- unanimous_expanded       : 「全員一致」の一覧から、表に載った議員全員に展開した
CREATE TYPE vote_basis_enum AS ENUM (
    'recorded_individual', 'individual_mark', 'group_expanded',
    'inferred_from_membership', 'unanimous_expanded'
);

-- 議会が公開している賛否の細かさ
CREATE TYPE vote_granularity_enum AS ENUM (
    'member', 'group', 'count', 'result_only', 'unpublished'
);

-- 出典の種類ごとのクセ（どこに・どの形式で・いつ載るか）
CREATE TABLE source_profiles (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    doc_kind TEXT NOT NULL UNIQUE,
    source_name TEXT NOT NULL,
    url TEXT,
    format TEXT NOT NULL,
    notes TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    checked_at DATE NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

ALTER TABLE source_profiles ENABLE ROW LEVEL SECURITY;

CREATE TRIGGER set_source_profiles_updated_at
    BEFORE UPDATE ON source_profiles
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- 採決（本会議・委員会、原案・修正案などを分ける）
CREATE TABLE vote_events (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    bill_id UUID NOT NULL REFERENCES bills(id) ON DELETE CASCADE,
    council_session_id UUID NOT NULL REFERENCES council_sessions(id) ON DELETE CASCADE,
    body TEXT NOT NULL DEFAULT 'plenary'
        CHECK (body IN ('plenary', 'committee')),
    motion_type TEXT NOT NULL DEFAULT 'original'
        CHECK (motion_type IN ('original', 'amendment', 'committee_report', 'procedural')),
    vote_date DATE,
    result TEXT,
    granularity vote_granularity_enum NOT NULL,
    is_unanimous BOOLEAN NOT NULL DEFAULT false,
    source_title TEXT NOT NULL,
    source_url TEXT NOT NULL,
    note TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (bill_id, body, motion_type)
);

ALTER TABLE vote_events ENABLE ROW LEVEL SECURITY;

CREATE TRIGGER set_vote_events_updated_at
    BEFORE UPDATE ON vote_events
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE INDEX idx_vote_events_council_session_id ON vote_events (council_session_id);

-- 会派単位の表決（原典の形のまま）
CREATE TABLE group_votes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    vote_event_id UUID NOT NULL REFERENCES vote_events(id) ON DELETE CASCADE,
    faction_id UUID NOT NULL REFERENCES factions(id) ON DELETE RESTRICT,
    option group_vote_option_enum NOT NULL,
    comment TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (vote_event_id, faction_id)
);

ALTER TABLE group_votes ENABLE ROW LEVEL SECURITY;

CREATE TRIGGER set_group_votes_updated_at
    BEFORE UPDATE ON group_votes
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE INDEX idx_group_votes_faction_id ON group_votes (faction_id);

-- 議員単位の表決（根拠つき）
CREATE TABLE member_votes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    vote_event_id UUID NOT NULL REFERENCES vote_events(id) ON DELETE CASCADE,
    member_id UUID NOT NULL REFERENCES council_members(id) ON DELETE CASCADE,
    -- 表決した当時の会派（会派を構成しない議員は null）
    faction_id UUID REFERENCES factions(id) ON DELETE RESTRICT,
    option vote_option_enum NOT NULL,
    basis vote_basis_enum NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (vote_event_id, member_id)
);

ALTER TABLE member_votes ENABLE ROW LEVEL SECURITY;

CREATE TRIGGER set_member_votes_updated_at
    BEFORE UPDATE ON member_votes
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE INDEX idx_member_votes_member_id ON member_votes (member_id);
