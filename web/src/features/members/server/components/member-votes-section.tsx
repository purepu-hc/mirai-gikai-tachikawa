import type { Route } from "next";
import Link from "next/link";
import { Badge } from "@/components/ui/badge";
import { routes } from "@/lib/routes";
import type { MemberVote, MemberVoteSession } from "../../shared/types/member";
import {
  basisNote,
  groupVotesBySession,
  VOTE_OPTION_LABELS,
} from "../../shared/utils/member-votes";

interface MemberVotesSectionProps {
  votes: MemberVote[];
}

/** 本会議での賛否（市議会だよりの表を議員ごとに並べたもの。数は出さない） */
export function MemberVotesSection({ votes }: MemberVotesSectionProps) {
  const sessions = groupVotesBySession(votes);

  return (
    <div className="flex flex-col gap-4">
      <p className="text-xs leading-relaxed text-mirai-text-muted">
        市議会だよりの「各議案等に対する賛否」の表を、この議員の欄だけ抜き出したものです。賛否の数を比べたり、評価したりするためのものではありません。委員会の採決は誰が賛成したかの記録が残らないため、本会議の採決だけを載せています。
      </p>
      {sessions.length === 0 ? (
        <p className="text-sm text-mirai-text-muted">
          まだ登録していません（令和8年の定例会から順に載せています）。
        </p>
      ) : (
        sessions.map((s) => (
          <SessionCard
            key={`${s.sessionStartDate}-${s.sessionName}`}
            session={s}
          />
        ))
      )}
    </div>
  );
}

function SessionCard({ session }: { session: MemberVoteSession }) {
  return (
    <div className="flex flex-col gap-3 rounded-2xl border border-mirai-border bg-white px-5 py-4">
      <span className="font-bold">{session.sessionName}</span>
      {session.splitVotes.length > 0 && (
        <div className="flex flex-col gap-2">
          <span className="text-xs text-mirai-text-secondary">
            賛否が分かれたもの
          </span>
          <ul className="flex flex-col gap-3 text-sm">
            {session.splitVotes.map((v) => (
              <VoteItem key={v.billId} vote={v} />
            ))}
          </ul>
        </div>
      )}
      {session.hasUnanimous && (
        <p className="text-sm text-mirai-text-secondary">
          {session.splitVotes.length > 0 ? "このほかの" : "この会期の"}
          議案・請願・陳情は、賛否が全員一致でした。
        </p>
      )}
      <div className="flex flex-wrap gap-x-4 gap-y-1 text-xs text-mirai-text-muted">
        {session.sources.map((src) => (
          <a
            key={src.url}
            href={src.url}
            target="_blank"
            rel="noopener noreferrer"
            className="underline"
          >
            出典：{src.title}
          </a>
        ))}
      </div>
    </div>
  );
}

function VoteItem({ vote }: { vote: MemberVote }) {
  const note = basisNote(vote.basis);
  return (
    <li className="flex flex-col gap-1">
      <div className="flex flex-wrap items-start justify-between gap-2">
        <span className="flex-1">
          {vote.isBillPublished ? (
            <Link
              href={routes.billDetail(vote.billId) as Route}
              className="underline hover:text-primary-accent"
            >
              {vote.billName}
            </Link>
          ) : (
            vote.billName
          )}
        </span>
        <Badge variant="light">{VOTE_OPTION_LABELS[vote.option]}</Badge>
      </div>
      <span className="text-xs text-mirai-text-muted">
        {[
          vote.billNumber,
          vote.result ? `結果：${vote.result}` : null,
          vote.factionName ? `会派：${vote.factionName}` : null,
          note ? `根拠：${note}` : null,
        ]
          .filter(Boolean)
          .join("・")}
      </span>
    </li>
  );
}
