import type { Metadata } from "next";
import { Container } from "@/components/layouts/container";
import { siteConfig } from "@/config/site.config";
import { DebtExplainer } from "@/features/budget/client/components/debt-explainer";
import debt from "@/features/budget/shared/data/tachikawa-debt.json";
import type { DebtData } from "@/features/budget/shared/types/debt";

export const metadata: Metadata = {
  title: `市の借金のしくみ（立川市版） | ${siteConfig.siteName}`,
  description:
    "市の借金（市債）のしくみを、タンクの水のたとえやお金の流れの図で子ども向けに説明し、立川市の場合の数字と財政の健康診断を紹介します。",
};

export default function BudgetDebtPage() {
  return (
    <Container className="pt-24 pb-12 md:pt-12 pc:max-w-6xl">
      <DebtExplainer data={debt as DebtData} />
    </Container>
  );
}
