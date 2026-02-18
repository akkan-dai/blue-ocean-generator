import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "ブルーオーシャン・ジェネレーター | チーム未来式",
  description:
    "AIが競合を無意味にする非競争戦略を生成。業種と悩みを入力するだけで、あなただけのブルーオーシャン戦略を提案します。",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="ja">
      <body className="min-h-screen antialiased">{children}</body>
    </html>
  );
}
