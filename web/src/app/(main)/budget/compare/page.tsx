import type { Metadata } from "next";
import { Container } from "@/components/layouts/container";
import { siteConfig } from "@/config/site.config";
import { BudgetCompare } from "@/features/budget/client/components/budget-compare";
import trend from "@/features/budget/shared/data/fiscal-indicators-tama26.json";
import tama26 from "@/features/budget/shared/data/tama26-r6-kessan.json";
import type { ComparisonData } from "@/features/budget/shared/types/budget";
import type { FiscalTrendData } from "@/features/budget/shared/types/debt";

export const metadata: Metadata = {
  title: `多摩26市とくらべる（令和6年度決算） | ${siteConfig.siteName}`,
  description:
    "立川市の市民1人あたりの歳出と、財政の4指標の推移を、総務省の決算統計で多摩26市や全国の似た市とくらべます。",
};

export default function BudgetComparePage() {
  return (
    <Container className="pt-24 pb-12 md:pt-12 pc:max-w-6xl">
      <BudgetCompare
        data={tama26 as ComparisonData}
        trend={trend as FiscalTrendData}
      />
    </Container>
  );
}
