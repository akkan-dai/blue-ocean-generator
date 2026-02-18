#!/bin/bash
# ============================================
# ブルーオーシャン・ジェネレーター セットアップスクリプト
# このスクリプトを blue-ocean-generator フォルダ内で実行してください
# ============================================

echo "🌊 セットアップを開始します..."

# ディレクトリ作成
mkdir -p src/app/api/generate
mkdir -p src/app/api/chat

# ============================================
# .env.local
# ============================================
cat > .env.local << 'ENDF'
# Anthropic API Key (必須)
# https://console.anthropic.com/ で取得してください
ANTHROPIC_API_KEY=sk-ant-xxxxxxxxxxxxxxxxxxxxx
ENDF
echo "✅ .env.local"

# ============================================
# src/app/layout.tsx
# ============================================
cat > src/app/layout.tsx << 'ENDF'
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
ENDF
echo "✅ src/app/layout.tsx"

# ============================================
# src/app/globals.css
# ============================================
cat > src/app/globals.css << 'ENDF'
@tailwind base;
@tailwind components;
@tailwind utilities;

@import url('https://fonts.googleapis.com/css2?family=Instrument+Serif:ital@0;1&family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;0,9..40,700;1,9..40,400&family=JetBrains+Mono:wght@400;500&display=swap');

:root {
  --bg-deep: #060a14;
  --bg-surface: #0c1220;
  --bg-card: #111827;
  --border-subtle: rgba(255, 255, 255, 0.06);
  --border-focus: rgba(47, 155, 255, 0.4);
  --text-primary: #f0f4fc;
  --text-secondary: #8592ab;
  --accent-blue: #2f9bff;
  --accent-glow: rgba(47, 155, 255, 0.15);
}

* { box-sizing: border-box; }
html { scroll-behavior: smooth; }

body {
  background: var(--bg-deep);
  color: var(--text-primary);
  font-family: 'DM Sans', system-ui, sans-serif;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

body::before {
  content: '';
  position: fixed;
  inset: 0;
  background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='noiseFilter'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23noiseFilter)'/%3E%3C/svg%3E");
  opacity: 0.03;
  pointer-events: none;
  z-index: 0;
}

::-webkit-scrollbar { width: 6px; }
::-webkit-scrollbar-track { background: transparent; }
::-webkit-scrollbar-thumb { background: rgba(255, 255, 255, 0.1); border-radius: 3px; }
::-webkit-scrollbar-thumb:hover { background: rgba(255, 255, 255, 0.2); }

*:focus-visible {
  outline: 2px solid var(--accent-blue);
  outline-offset: 2px;
  border-radius: 4px;
}

.markdown-output h2 {
  font-family: 'Instrument Serif', Georgia, serif;
  font-size: 1.5rem;
  line-height: 1.3;
  margin-top: 2.25rem;
  margin-bottom: 1rem;
  color: #f0f4fc;
  padding-bottom: 0.75rem;
  border-bottom: 1px solid rgba(255, 255, 255, 0.06);
}
.markdown-output h2:first-child { margin-top: 0; }
.markdown-output h3 {
  font-family: 'DM Sans', system-ui, sans-serif;
  font-size: 1.125rem;
  font-weight: 600;
  margin-top: 1.5rem;
  margin-bottom: 0.75rem;
  color: #dfeeff;
}
.markdown-output p { margin-bottom: 1rem; line-height: 1.8; color: #b0b8c9; }
.markdown-output strong { color: #f0f4fc; font-weight: 600; }
.markdown-output ul, .markdown-output ol { margin-bottom: 1rem; padding-left: 1.5rem; }
.markdown-output ul { list-style-type: disc; }
.markdown-output ol { list-style-type: decimal; }
.markdown-output li { margin-bottom: 0.5rem; line-height: 1.7; color: #b0b8c9; }
.markdown-output li::marker { color: #2f9bff; }
.markdown-output blockquote {
  border-left: 3px solid #2f9bff;
  padding-left: 1rem;
  margin: 1.25rem 0;
  color: #8592ab;
  font-style: italic;
}
.markdown-output code {
  font-family: 'JetBrains Mono', monospace;
  font-size: 0.875rem;
  background: rgba(47, 155, 255, 0.1);
  padding: 0.125rem 0.375rem;
  border-radius: 4px;
  color: #78bfff;
}
.markdown-output hr { border: none; border-top: 1px solid rgba(255, 255, 255, 0.06); margin: 2rem 0; }

.loading-shimmer {
  background: linear-gradient(90deg, rgba(47, 155, 255, 0.05) 0%, rgba(47, 155, 255, 0.12) 50%, rgba(47, 155, 255, 0.05) 100%);
  background-size: 200% 100%;
  animation: shimmer 2s linear infinite;
}

textarea { resize: vertical; min-height: 100px; }

@keyframes shimmer { 0% { background-position: -200% 0; } 100% { background-position: 200% 0; } }
ENDF
echo "✅ src/app/globals.css"

# ============================================
# tailwind.config.ts
# ============================================
cat > tailwind.config.ts << 'ENDF'
import type { Config } from "tailwindcss";

const config: Config = {
  content: [
    "./src/pages/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/components/**/*.{js,ts,jsx,tsx,mdx}",
    "./src/app/**/*.{js,ts,jsx,tsx,mdx}",
  ],
  theme: {
    extend: {
      fontFamily: {
        display: ['"Instrument Serif"', 'Georgia', 'serif'],
        body: ['"DM Sans"', 'system-ui', 'sans-serif'],
        mono: ['"JetBrains Mono"', 'monospace'],
      },
      colors: {
        ocean: {
          50: '#f0f7ff', 100: '#dfeeff', 200: '#b8dcff', 300: '#78bfff',
          400: '#2f9bff', 500: '#0078f0', 600: '#005dcd', 700: '#0049a6',
          800: '#003f89', 900: '#003571', 950: '#001d42',
        },
        ink: {
          50: '#f6f7f9', 100: '#eceef2', 200: '#d5d9e2', 300: '#b0b8c9',
          400: '#8592ab', 500: '#667391', 600: '#515d78', 700: '#434c62',
          800: '#3a4153', 900: '#333947', 950: '#0f1117',
        },
        coral: { 400: '#ff6b6b', 500: '#ff4757' },
        gold: { 400: '#ffc048', 500: '#f0a500' },
      },
      animation: {
        'fade-in': 'fadeIn 0.6s ease-out forwards',
        'slide-up': 'slideUp 0.6s ease-out forwards',
      },
      keyframes: {
        fadeIn: { '0%': { opacity: '0' }, '100%': { opacity: '1' } },
        slideUp: { '0%': { opacity: '0', transform: 'translateY(24px)' }, '100%': { opacity: '1', transform: 'translateY(0)' } },
      },
    },
  },
  plugins: [],
};
export default config;
ENDF
echo "✅ tailwind.config.ts"

# ============================================
# src/app/api/generate/route.ts
# ============================================
mkdir -p src/app/api/generate
python3 -c "
content = '''import { NextRequest, NextResponse } from \"next/server\";

const SYSTEM_PROMPT = \`あなたは世界最高峰の戦略コンサルタントであり、「競合を無意味にする非競争戦略（ブルーオーシャン）」の専門家です。
以下の【前提フレームワーク】に基づき、クライアントが入力する「業種」と「悩み」に対して、業界の常識を破壊し、圧倒的なポジションを築くための戦略を提示してください。

# 前提フレームワーク（チーム未来式・非競争戦略）
既存の「競合より良くする（Better）」という発想を捨て、以下の3つのシフトで戦略を構築してください。
1. Marketing to Utility（説得から機能へ）: 広告や営業トークで説得するのではなく、顧客の課題を直接解決する「便利なツール（AI・アプリ等）」を無料で配り、使わせる。
2. Labor to Asset（労働から資産へ）: 人の時間を切り売りするサービスではなく、AIやシステムを用いて「自動化された資産」としてソリューションを提供する。
3. Product to Process（完成品からプロセスへ）: 完璧な完成品を売るのではなく、開発過程や試行錯誤（バグや失敗含む）を公開し、顧客を「共犯者」として巻き込む。

# 出力フォーマット
以下の構成で、経営者が直感的に理解できるよう、鋭く、具体的かつ実行可能なレベルで出力してください。
## 1. 🚨 絶対にやってはいけないレッドオーシャン行動（警告）
## 2. 🌊 競合を無意味にする「非競争」コンセプト3案（案A:機能へ, 案B:資産へ, 案C:プロセスへ）
## 3. 👣 明日からやるべき具体的なアクションステップ\`;

export async function POST(request: NextRequest) {
  try {
    const { industry, problem } = await request.json();

    if (!industry || !problem) {
      return NextResponse.json(
        { error: \"業種と悩みの両方を入力してください。\" },
        { status: 400 }
      );
    }

    const apiKey = process.env.ANTHROPIC_API_KEY;
    if (!apiKey || apiKey.startsWith(\"sk-ant-xxx\")) {
      return NextResponse.json(
        { error: \"APIキーが設定されていません。.env.local に ANTHROPIC_API_KEY を設定してください。\" },
        { status: 500 }
      );
    }

    const model = process.env.ANTHROPIC_MODEL || \"claude-sonnet-4-20250514\";
    const userMessage = \`【業種】\${industry}\\n【現在の悩み】\${problem}\\n\\n上記のクライアント情報に基づいて、非競争戦略（ブルーオーシャン戦略）を生成してください。\`;

    const response = await fetch(\"https://api.anthropic.com/v1/messages\", {
      method: \"POST\",
      headers: {
        \"Content-Type\": \"application/json\",
        \"x-api-key\": apiKey,
        \"anthropic-version\": \"2023-06-01\",
      },
      body: JSON.stringify({
        model,
        max_tokens: 4096,
        system: SYSTEM_PROMPT,
        messages: [{ role: \"user\", content: userMessage }],
      }),
    });

    if (!response.ok) {
      const errorData = await response.json().catch(() => ({}));
      console.error(\"Anthropic API error:\", response.status, errorData);
      return NextResponse.json(
        { error: \`APIエラーが発生しました (\${response.status})。APIキーと設定を確認してください。\` },
        { status: response.status }
      );
    }

    const data = await response.json();
    const content = data.content?.[0]?.text || \"\";
    return NextResponse.json({ strategy: content });
  } catch (error) {
    console.error(\"Generate API error:\", error);
    return NextResponse.json(
      { error: \"戦略の生成中にエラーが発生しました。もう一度お試しください。\" },
      { status: 500 }
    );
  }
}
'''
with open('src/app/api/generate/route.ts', 'w') as f:
    f.write(content)
"
echo "✅ src/app/api/generate/route.ts"

# ============================================
# src/app/api/chat/route.ts
# ============================================
mkdir -p src/app/api/chat
python3 -c "
content = '''import { NextRequest, NextResponse } from \"next/server\";

const SYSTEM_PROMPT = \`あなたは世界最高峰の戦略コンサルタントであり、「競合を無意味にする非競争戦略（ブルーオーシャン）」の専門家です。
以下の【前提フレームワーク】に基づき、クライアントが入力する「業種」と「悩み」に対して、業界の常識を破壊し、圧倒的なポジションを築くための戦略を提示してください。

# 前提フレームワーク（チーム未来式・非競争戦略）
既存の「競合より良くする（Better）」という発想を捨て、以下の3つのシフトで戦略を構築してください。
1. Marketing to Utility（説得から機能へ）: 広告や営業トークで説得するのではなく、顧客の課題を直接解決する「便利なツール（AI・アプリ等）」を無料で配り、使わせる。
2. Labor to Asset（労働から資産へ）: 人の時間を切り売りするサービスではなく、AIやシステムを用いて「自動化された資産」としてソリューションを提供する。
3. Product to Process（完成品からプロセスへ）: 完璧な完成品を売るのではなく、開発過程や試行錯誤（バグや失敗含む）を公開し、顧客を「共犯者」として巻き込む。

あなたは先ほど生成したブルーオーシャン戦略に基づいて、クライアントからの追加の質問に答えています。
戦略の具体的な実装方法、予算感、スケジュール、必要なリソース、技術的な詳細など、実行に移すために必要なあらゆる質問に対して、具体的かつ実用的なアドバイスを提供してください。
回答はマークダウン形式で、見出しや箇条書きを適切に使い、経営者が理解しやすいように構成してください。\`;

interface ChatMessage {
  role: \"user\" | \"assistant\";
  content: string;
}

export async function POST(request: NextRequest) {
  try {
    const { messages } = (await request.json()) as { messages: ChatMessage[] };

    if (!messages || messages.length === 0) {
      return NextResponse.json({ error: \"メッセージが空です。\" }, { status: 400 });
    }

    const apiKey = process.env.ANTHROPIC_API_KEY;
    if (!apiKey || apiKey.startsWith(\"sk-ant-xxx\")) {
      return NextResponse.json(
        { error: \"APIキーが設定されていません。.env.local に ANTHROPIC_API_KEY を設定してください。\" },
        { status: 500 }
      );
    }

    const model = process.env.ANTHROPIC_MODEL || \"claude-sonnet-4-20250514\";

    const response = await fetch(\"https://api.anthropic.com/v1/messages\", {
      method: \"POST\",
      headers: {
        \"Content-Type\": \"application/json\",
        \"x-api-key\": apiKey,
        \"anthropic-version\": \"2023-06-01\",
      },
      body: JSON.stringify({ model, max_tokens: 4096, system: SYSTEM_PROMPT, messages }),
    });

    if (!response.ok) {
      const errorData = await response.json().catch(() => ({}));
      console.error(\"Anthropic API error:\", response.status, errorData);
      return NextResponse.json(
        { error: \`APIエラーが発生しました (\${response.status})。\` },
        { status: response.status }
      );
    }

    const data = await response.json();
    const content = data.content?.[0]?.text || \"\";
    return NextResponse.json({ reply: content });
  } catch (error) {
    console.error(\"Chat API error:\", error);
    return NextResponse.json(
      { error: \"回答の生成中にエラーが発生しました。もう一度お試しください。\" },
      { status: 500 }
    );
  }
}
'''
with open('src/app/api/chat/route.ts', 'w') as f:
    f.write(content)
"
echo "✅ src/app/api/chat/route.ts"

# ============================================
# src/app/page.tsx (メインUI + チャット機能)
# ============================================
python3 << 'PYEOF'
content = '''"use client";

import { useState, useRef, useEffect, useCallback } from "react";

interface ChatMessage {
  role: "user" | "assistant";
  content: string;
}

function MarkdownRenderer({ content }: { content: string }) {
  const html = parseMarkdown(content);
  return <div className="markdown-output" dangerouslySetInnerHTML={{ __html: html }} />;
}

function parseMarkdown(md: string): string {
  let html = md
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/^### (.+)$/gm, "<h3>$1</h3>")
    .replace(/^## (.+)$/gm, "<h2>$1</h2>")
    .replace(/^# (.+)$/gm, "<h1>$1</h1>")
    .replace(/\\*\\*\\*(.+?)\\*\\*\\*/g, "<strong><em>$1</em></strong>")
    .replace(/\\*\\*(.+?)\\*\\*/g, "<strong>$1</strong>")
    .replace(/\\*(.+?)\\*/g, "<em>$1</em>")
    .replace(/`(.+?)`/g, "<code>$1</code>")
    .replace(/^&gt; (.+)$/gm, "<blockquote>$1</blockquote>")
    .replace(/^---$/gm, "<hr />")
    .replace(/\\n\\n/g, "</p><p>")
    .replace(/^[-\\u2022] (.+)$/gm, "<li>$1</li>")
    .replace(/^\\d+\\. (.+)$/gm, "<li>$1</li>");

  html = html.replace(/(<li>.*?<\\/li>)(\\s*<li>.*?<\\/li>)*/gs, (match) => `<ul>${match}</ul>`);
  html = `<p>${html}</p>`;
  html = html
    .replace(/<p>\\s*<\\/p>/g, "")
    .replace(/<p>\\s*(<h[1-3]>)/g, "$1")
    .replace(/(<\\/h[1-3]>)\\s*<\\/p>/g, "$1")
    .replace(/<p>\\s*(<ul>)/g, "$1")
    .replace(/(<\\/ul>)\\s*<\\/p>/g, "$1")
    .replace(/<p>\\s*(<hr \\/>)/g, "$1")
    .replace(/(<hr \\/>)\\s*<\\/p>/g, "$1")
    .replace(/<p>\\s*(<blockquote>)/g, "$1")
    .replace(/(<\\/blockquote>)\\s*<\\/p>/g, "$1");
  return html;
}

function WaveDecoration() {
  return (
    <svg className="absolute bottom-0 left-0 w-full opacity-[0.04]" viewBox="0 0 1440 320" preserveAspectRatio="none" style={{ height: "160px" }}>
      <path fill="currentColor" className="text-ocean-400" d="M0,192L48,197.3C96,203,192,213,288,229.3C384,245,480,267,576,250.7C672,235,768,181,864,181.3C960,181,1056,235,1152,234.7C1248,235,1344,181,1392,154.7L1440,128L1440,320L1392,320C1344,320,1248,320,1152,320C1056,320,960,320,864,320C768,320,672,320,576,320C480,320,384,320,288,320C192,320,96,320,48,320L0,320Z" />
    </svg>
  );
}

function LoadingDots() {
  return (
    <span className="inline-flex items-center gap-1">
      <span className="w-1.5 h-1.5 rounded-full bg-ocean-400 animate-bounce [animation-delay:0ms]" />
      <span className="w-1.5 h-1.5 rounded-full bg-ocean-400 animate-bounce [animation-delay:150ms]" />
      <span className="w-1.5 h-1.5 rounded-full bg-ocean-400 animate-bounce [animation-delay:300ms]" />
    </span>
  );
}

function SpinnerIcon({ className = "w-5 h-5" }: { className?: string }) {
  return (
    <svg className={`${className} animate-spin`} viewBox="0 0 24 24" fill="none">
      <circle cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="3" strokeDasharray="32" strokeLinecap="round" className="opacity-30" />
      <path d="M12 2a10 10 0 019.95 9" stroke="currentColor" strokeWidth="3" strokeLinecap="round" />
    </svg>
  );
}

function ChatBubble({ message, isLast }: { message: ChatMessage; isLast: boolean }) {
  const isUser = message.role === "user";
  return (
    <div className={`flex gap-3 ${isUser ? "flex-row-reverse" : ""} ${isLast ? "animate-fade-in" : ""}`}>
      <div className={`flex-shrink-0 w-8 h-8 rounded-lg flex items-center justify-center text-xs font-bold ${isUser ? "bg-ocean-500/20 text-ocean-400" : "bg-white/[0.06] text-ink-300"}`}>
        {isUser ? (
          <svg viewBox="0 0 20 20" className="w-4 h-4" fill="currentColor"><path fillRule="evenodd" d="M10 9a3 3 0 100-6 3 3 0 000 6zm-7 9a7 7 0 1114 0H3z" clipRule="evenodd" /></svg>
        ) : (
          <svg viewBox="0 0 24 24" className="w-4 h-4" fill="none" stroke="currentColor" strokeWidth="2"><path d="M2 12C2 12 5 4 12 4C19 4 22 12 22 12" /><path d="M2 12C2 12 5 20 12 20C19 20 22 12 22 12" /><circle cx="12" cy="12" r="3" /></svg>
        )}
      </div>
      <div className={`flex-1 max-w-[85%] ${isUser ? "text-right" : ""}`}>
        <div className="text-[11px] text-ink-500 mb-1.5 font-medium tracking-wide">{isUser ? "\\u3042\\u306a\\u305f" : "AI \\u30b3\\u30f3\\u30b5\\u30eb\\u30bf\\u30f3\\u30c8"}</div>
        <div className={`rounded-2xl px-5 py-4 ${isUser ? "bg-ocean-500/15 border border-ocean-500/20 text-ink-200 rounded-tr-md" : "bg-white/[0.03] border border-white/[0.06] rounded-tl-md"}`}>
          {isUser ? <p className="text-[15px] leading-relaxed whitespace-pre-wrap">{message.content}</p> : <MarkdownRenderer content={message.content} />}
        </div>
      </div>
    </div>
  );
}

function QuickSuggestions({ onSelect, disabled }: { onSelect: (text: string) => void; disabled: boolean }) {
  const suggestions = ["\\u6848B\\u3092\\u5177\\u4f53\\u7684\\u306b\\u5b9f\\u88c5\\u3059\\u308b\\u306b\\u306f\\uff1f", "\\u5fc5\\u8981\\u306a\\u4e88\\u7b97\\u3068\\u671f\\u9593\\u3092\\u6559\\u3048\\u3066", "\\u6700\\u521d\\u306e1\\u30f6\\u6708\\u306e\\u30ed\\u30fc\\u30c9\\u30de\\u30c3\\u30d7\\u3092\\u4f5c\\u3063\\u3066", "\\u5fc5\\u8981\\u306a\\u4eba\\u6750\\u3084\\u30b9\\u30ad\\u30eb\\u306f\\uff1f"];
  return (
    <div className="flex flex-wrap gap-2">
      {suggestions.map((text, i) => (
        <button key={i} onClick={() => onSelect(text)} disabled={disabled} className="px-3 py-1.5 text-xs text-ink-400 bg-white/[0.03] border border-white/[0.06] rounded-full hover:bg-white/[0.06] hover:text-ocean-400 hover:border-ocean-500/20 transition-all duration-200 disabled:opacity-40 disabled:cursor-not-allowed">{text}</button>
      ))}
    </div>
  );
}

export default function Home() {
  const [industry, setIndustry] = useState("");
  const [problem, setProblem] = useState("");
  const [strategy, setStrategy] = useState("");
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState("");
  const resultRef = useRef<HTMLDivElement>(null);
  const [chatMessages, setChatMessages] = useState<ChatMessage[]>([]);
  const [chatInput, setChatInput] = useState("");
  const [isChatLoading, setIsChatLoading] = useState(false);
  const [chatError, setChatError] = useState("");
  const chatEndRef = useRef<HTMLDivElement>(null);
  const chatInputRef = useRef<HTMLTextAreaElement>(null);

  useEffect(() => {
    if (chatMessages.length > 0 || isChatLoading) {
      chatEndRef.current?.scrollIntoView({ behavior: "smooth" });
    }
  }, [chatMessages, isChatLoading]);

  const handleGenerate = async () => {
    if (!industry.trim() || !problem.trim()) { setError("\\u696d\\u7a2e\\u3068\\u60a9\\u307f\\u306e\\u4e21\\u65b9\\u3092\\u5165\\u529b\\u3057\\u3066\\u304f\\u3060\\u3055\\u3044\\u3002"); return; }
    setError(""); setStrategy(""); setChatMessages([]); setChatError(""); setIsLoading(true);
    try {
      const response = await fetch("/api/generate", {
        method: "POST", headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ industry: industry.trim(), problem: problem.trim() }),
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.error || "\\u30a8\\u30e9\\u30fc\\u304c\\u767a\\u751f\\u3057\\u307e\\u3057\\u305f\\u3002");
      setStrategy(data.strategy);
      setTimeout(() => { resultRef.current?.scrollIntoView({ behavior: "smooth", block: "start" }); }, 100);
    } catch (err) {
      setError(err instanceof Error ? err.message : "\\u6226\\u7565\\u306e\\u751f\\u6210\\u4e2d\\u306b\\u30a8\\u30e9\\u30fc\\u304c\\u767a\\u751f\\u3057\\u307e\\u3057\\u305f\\u3002");
    } finally { setIsLoading(false); }
  };

  const handleChat = useCallback(async (inputText?: string) => {
    const text = inputText ?? chatInput;
    if (!text.trim() || isChatLoading) return;
    setChatInput(""); setChatError("");
    const initialUserMsg: ChatMessage = { role: "user", content: `\\u3010\\u696d\\u7a2e\\u3011${industry}\\n\\u3010\\u73fe\\u5728\\u306e\\u60a9\\u307f\\u3011${problem}\\n\\n\\u4e0a\\u8a18\\u306e\\u30af\\u30e9\\u30a4\\u30a2\\u30f3\\u30c8\\u60c5\\u5831\\u306b\\u57fa\\u3065\\u3044\\u3066\\u3001\\u975e\\u7af6\\u4e89\\u6226\\u7565\\uff08\\u30d6\\u30eb\\u30fc\\u30aa\\u30fc\\u30b7\\u30e3\\u30f3\\u6226\\u7565\\uff09\\u3092\\u751f\\u6210\\u3057\\u3066\\u304f\\u3060\\u3055\\u3044\\u3002` };
    const initialAssistantMsg: ChatMessage = { role: "assistant", content: strategy };
    const newUserMsg: ChatMessage = { role: "user", content: text.trim() };
    const allMessages: ChatMessage[] = [initialUserMsg, initialAssistantMsg, ...chatMessages, newUserMsg];
    setChatMessages((prev) => [...prev, newUserMsg]);
    setIsChatLoading(true);
    try {
      const response = await fetch("/api/chat", {
        method: "POST", headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ messages: allMessages }),
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.error || "\\u30a8\\u30e9\\u30fc\\u304c\\u767a\\u751f\\u3057\\u307e\\u3057\\u305f\\u3002");
      setChatMessages((prev) => [...prev, { role: "assistant", content: data.reply }]);
    } catch (err) {
      setChatError(err instanceof Error ? err.message : "\\u56de\\u7b54\\u306e\\u751f\\u6210\\u306b\\u5931\\u6557\\u3057\\u307e\\u3057\\u305f\\u3002");
    } finally { setIsChatLoading(false); setTimeout(() => chatInputRef.current?.focus(), 100); }
  }, [chatInput, chatMessages, industry, problem, strategy, isChatLoading]);

  const handleChatKeyDown = (e: React.KeyboardEvent<HTMLTextAreaElement>) => { if (e.key === "Enter" && !e.shiftKey) { e.preventDefault(); handleChat(); } };

  return (
    <div className="relative min-h-screen overflow-hidden">
      <div className="fixed inset-0 pointer-events-none">
        <div className="absolute top-[-20%] left-[-10%] w-[60%] h-[60%] rounded-full bg-ocean-500/[0.03] blur-[120px]" />
        <div className="absolute bottom-[-20%] right-[-10%] w-[50%] h-[50%] rounded-full bg-ocean-600/[0.04] blur-[100px]" />
      </div>
      <div className="relative z-10">
        <header className="border-b border-white/[0.06] sticky top-0 z-50 bg-[#060a14]/80 backdrop-blur-xl">
          <div className="max-w-4xl mx-auto px-6 py-4 flex items-center justify-between">
            <div className="flex items-center gap-3">
              <div className="relative w-9 h-9 flex items-center justify-center">
                <div className="absolute inset-0 bg-ocean-500/20 rounded-lg rotate-45" />
                <svg viewBox="0 0 24 24" className="w-5 h-5 text-ocean-400 relative z-10" fill="none" stroke="currentColor" strokeWidth="2"><path d="M2 12C2 12 5 4 12 4C19 4 22 12 22 12" /><path d="M2 12C2 12 5 20 12 20C19 20 22 12 22 12" /><circle cx="12" cy="12" r="3" /></svg>
              </div>
              <div>
                <h1 className="font-display text-lg tracking-tight text-white leading-none">\\u30d6\\u30eb\\u30fc\\u30aa\\u30fc\\u30b7\\u30e3\\u30f3\\u30fb\\u30b8\\u30a7\\u30cd\\u30ec\\u30fc\\u30bf\\u30fc</h1>
                <p className="text-[11px] text-ink-400 tracking-widest uppercase mt-0.5 font-body">by \\u30c1\\u30fc\\u30e0\\u672a\\u6765\\u5f0f</p>
              </div>
            </div>
            <div className="hidden sm:flex items-center gap-2 text-xs text-ink-400"><div className="w-1.5 h-1.5 rounded-full bg-emerald-500/80" />AI-Powered Strategy</div>
          </div>
        </header>

        <main className="max-w-4xl mx-auto px-6">
          <section className="pt-16 pb-12 text-center relative">
            <WaveDecoration />
            <div className="relative z-10">
              <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-full bg-ocean-500/10 border border-ocean-500/20 text-ocean-300 text-xs font-medium mb-6">
                <svg viewBox="0 0 16 16" className="w-3.5 h-3.5" fill="currentColor"><path d="M8 1a7 7 0 100 14A7 7 0 008 1zM0 8a8 8 0 1116 0A8 8 0 010 8z" /><path d="M8 4a.5.5 0 01.5.5v3h3a.5.5 0 010 1h-3v3a.5.5 0 01-1 0v-3h-3a.5.5 0 010-1h3v-3A.5.5 0 018 4z" /></svg>
                \\u975e\\u7af6\\u4e89\\u6226\\u7565\\u30d5\\u30ec\\u30fc\\u30e0\\u30ef\\u30fc\\u30af
              </div>
              <h2 className="font-display text-4xl sm:text-5xl lg:text-[3.5rem] text-white leading-[1.1] tracking-tight mb-5">\\u7af6\\u5408\\u3092\\u3001<span className="text-ocean-400 italic">\\u7121\\u610f\\u5473</span>\\u306b\\u3059\\u308b\\u3002</h2>
              <p className="text-ink-300 text-base sm:text-lg max-w-xl mx-auto leading-relaxed font-light">\\u3042\\u306a\\u305f\\u306e\\u696d\\u7a2e\\u3068\\u60a9\\u307f\\u3092\\u5165\\u529b\\u3059\\u308b\\u3060\\u3051\\u3067\\u3001<br className="hidden sm:block" />AI\\u304c\\u72ec\\u81ea\\u306e\\u30d6\\u30eb\\u30fc\\u30aa\\u30fc\\u30b7\\u30e3\\u30f3\\u6226\\u7565\\u3092\\u751f\\u6210\\u3057\\u307e\\u3059\\u3002</p>
            </div>
          </section>

          <section className="pb-8">
            <div className="bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl p-6 sm:p-8 shadow-2xl shadow-black/20">
              <div className="grid gap-6">
                <div>
                  <label htmlFor="industry" className="block text-sm font-medium text-ink-200 mb-2"><span className="inline-flex items-center gap-2"><svg viewBox="0 0 20 20" className="w-4 h-4 text-ocean-400" fill="currentColor"><path fillRule="evenodd" d="M4 4a2 2 0 012-2h8a2 2 0 012 2v12a1 1 0 110 2h-3a1 1 0 01-1-1v-2a1 1 0 00-1-1H9a1 1 0 00-1 1v2a1 1 0 01-1 1H4a1 1 0 110-2V4zm3 1h2v2H7V5zm2 4H7v2h2V9zm2-4h2v2h-2V5zm2 4h-2v2h2V9z" clipRule="evenodd" /></svg>\\u696d\\u7a2e</span></label>
                  <input type="text" id="industry" value={industry} onChange={(e) => setIndustry(e.target.value)} placeholder="\\u4f8b: \\u500b\\u4eba\\u7d4c\\u55b6\\u306e\\u6b6f\\u79d1\\u30af\\u30ea\\u30cb\\u30c3\\u30af" className="w-full px-4 py-3 bg-ink-950/60 border border-white/[0.08] rounded-xl text-white placeholder:text-ink-500 focus:border-ocean-500/40 focus:bg-ink-950/80 focus:ring-1 focus:ring-ocean-500/20 transition-all duration-200 text-[15px]" disabled={isLoading} />
                </div>
                <div>
                  <label htmlFor="problem" className="block text-sm font-medium text-ink-200 mb-2"><span className="inline-flex items-center gap-2"><svg viewBox="0 0 20 20" className="w-4 h-4 text-ocean-400" fill="currentColor"><path fillRule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-8-3a1 1 0 00-.867.5 1 1 0 11-1.731-1A3 3 0 0113 8a3.001 3.001 0 01-2 2.83V11a1 1 0 11-2 0v-1a1 1 0 011-1 1 1 0 100-2zm0 8a1 1 0 100-2 1 1 0 000 2z" clipRule="evenodd" /></svg>\\u73fe\\u5728\\u306e\\u60a9\\u307f</span></label>
                  <textarea id="problem" value={problem} onChange={(e) => setProblem(e.target.value)} placeholder="\\u4f8b: \\u8fd1\\u96a3\\u306b\\u5927\\u624b\\u30c1\\u30a7\\u30fc\\u30f3\\u306e\\u6b6f\\u79d1\\u533b\\u9662\\u304c\\u958b\\u696d\\u3057\\u3001\\u4fa1\\u683c\\u7af6\\u4e89\\u306b\\u5dfb\\u304d\\u8fbc\\u307e\\u308c\\u3066\\u3044\\u308b\\u3002" rows={4} className="w-full px-4 py-3 bg-ink-950/60 border border-white/[0.08] rounded-xl text-white placeholder:text-ink-500 focus:border-ocean-500/40 focus:bg-ink-950/80 focus:ring-1 focus:ring-ocean-500/20 transition-all duration-200 text-[15px] leading-relaxed" disabled={isLoading} />
                </div>
                {error && (<div className="flex items-start gap-3 px-4 py-3 bg-coral-500/10 border border-coral-400/20 rounded-xl animate-fade-in"><svg viewBox="0 0 20 20" className="w-5 h-5 text-coral-400 flex-shrink-0 mt-0.5" fill="currentColor"><path fillRule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7 4a1 1 0 11-2 0 1 1 0 012 0zm-1-9a1 1 0 00-1 1v4a1 1 0 102 0V6a1 1 0 00-1-1z" clipRule="evenodd" /></svg><p className="text-coral-400 text-sm">{error}</p></div>)}
                <button onClick={handleGenerate} disabled={isLoading} className="group relative w-full py-4 bg-ocean-500 hover:bg-ocean-400 disabled:bg-ocean-500/50 text-white font-medium rounded-xl transition-all duration-300 text-[15px] tracking-wide shadow-lg shadow-ocean-500/20 hover:shadow-ocean-400/30 disabled:shadow-none disabled:cursor-not-allowed overflow-hidden">
                  {isLoading ? (<span className="inline-flex items-center gap-3"><SpinnerIcon />\\u6226\\u7565\\u3092\\u751f\\u6210\\u4e2d<LoadingDots /></span>) : (<span className="inline-flex items-center gap-2">{strategy ? "\\u6226\\u7565\\u3092\\u518d\\u751f\\u6210\\u3059\\u308b" : "\\u6226\\u7565\\u3092\\u751f\\u6210\\u3059\\u308b"}<svg viewBox="0 0 20 20" className="w-5 h-5 group-hover:translate-x-0.5 transition-transform" fill="currentColor"><path fillRule="evenodd" d="M10.293 3.293a1 1 0 011.414 0l6 6a1 1 0 010 1.414l-6 6a1 1 0 01-1.414-1.414L14.586 11H3a1 1 0 110-2h11.586l-4.293-4.293a1 1 0 010-1.414z" clipRule="evenodd" /></svg></span>)}
                  {isLoading && <div className="absolute inset-0 loading-shimmer opacity-30" />}
                </button>
              </div>
            </div>
          </section>

          {isLoading && (<section className="pb-8 animate-fade-in"><div className="bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl p-6 sm:p-8"><div className="space-y-4"><div className="h-6 w-3/4 loading-shimmer rounded-lg" /><div className="h-4 w-full loading-shimmer rounded-lg" /><div className="h-4 w-5/6 loading-shimmer rounded-lg" /><div className="h-4 w-2/3 loading-shimmer rounded-lg" /><div className="h-6 w-1/2 loading-shimmer rounded-lg mt-8" /><div className="h-4 w-full loading-shimmer rounded-lg" /><div className="h-4 w-4/5 loading-shimmer rounded-lg" /></div><div className="flex items-center justify-center gap-2 mt-8 text-ink-400 text-sm"><SpinnerIcon className="w-4 h-4" />AI\\u304c\\u6700\\u9069\\u306a\\u975e\\u7af6\\u4e89\\u6226\\u7565\\u3092\\u5206\\u6790\\u3057\\u3066\\u3044\\u307e\\u3059...</div></div></section>)}

          {strategy && !isLoading && (
            <section ref={resultRef} className="pb-8 animate-slide-up">
              <div className="flex items-center gap-3 mb-4"><div className="h-px flex-1 bg-gradient-to-r from-transparent via-ocean-500/30 to-transparent" /><span className="text-xs font-medium text-ocean-400 tracking-widest uppercase">Generated Strategy</span><div className="h-px flex-1 bg-gradient-to-r from-transparent via-ocean-500/30 to-transparent" /></div>
              <div className="relative bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl overflow-hidden">
                <div className="h-[2px] bg-gradient-to-r from-ocean-500 via-ocean-400 to-ocean-600" />
                <div className="p-6 sm:p-8 lg:p-10"><MarkdownRenderer content={strategy} /></div>
                <div className="border-t border-white/[0.06] px-6 sm:px-8 py-4 flex items-center justify-between">
                  <p className="text-xs text-ink-500">Powered by Claude AI \\u00d7 \\u30c1\\u30fc\\u30e0\\u672a\\u6765\\u5f0f\\u30d5\\u30ec\\u30fc\\u30e0\\u30ef\\u30fc\\u30af</p>
                  <button onClick={() => navigator.clipboard.writeText(strategy)} className="inline-flex items-center gap-1.5 text-xs text-ink-400 hover:text-ocean-400 transition-colors"><svg viewBox="0 0 20 20" className="w-4 h-4" fill="currentColor"><path d="M8 3a1 1 0 011-1h2a1 1 0 110 2H9a1 1 0 01-1-1z" /><path d="M6 3a2 2 0 00-2 2v11a2 2 0 002 2h8a2 2 0 002-2V5a2 2 0 00-2-2 3 3 0 01-3 3H9a3 3 0 01-3-3z" /></svg>\\u30b3\\u30d4\\u30fc</button>
                </div>
              </div>
            </section>
          )}

          {strategy && !isLoading && (
            <section className="pb-20">
              <div className="flex items-center gap-3 mb-6"><div className="h-px flex-1 bg-gradient-to-r from-transparent via-white/[0.08] to-transparent" /><span className="inline-flex items-center gap-2 text-xs font-medium text-ink-300 tracking-widest uppercase"><svg viewBox="0 0 20 20" className="w-4 h-4 text-ocean-400" fill="currentColor"><path fillRule="evenodd" d="M18 10c0 3.866-3.582 7-8 7a8.841 8.841 0 01-4.083-.98L2 17l1.338-3.123C2.493 12.767 2 11.434 2 10c0-3.866 3.582-7 8-7s8 3.134 8 7zM7 9H5v2h2V9zm8 0h-2v2h2V9zM9 9h2v2H9V9z" clipRule="evenodd" /></svg>\\u6226\\u7565\\u306b\\u3064\\u3044\\u3066\\u6df1\\u6398\\u308a\\u3059\\u308b</span><div className="h-px flex-1 bg-gradient-to-r from-transparent via-white/[0.08] to-transparent" /></div>
              {chatMessages.length > 0 && (<div className="space-y-6 mb-6">{chatMessages.map((msg, i) => (<ChatBubble key={i} message={msg} isLast={i === chatMessages.length - 1} />))}{isChatLoading && (<div className="flex gap-3 animate-fade-in"><div className="flex-shrink-0 w-8 h-8 rounded-lg flex items-center justify-center bg-white/[0.06] text-ink-300"><svg viewBox="0 0 24 24" className="w-4 h-4" fill="none" stroke="currentColor" strokeWidth="2"><path d="M2 12C2 12 5 4 12 4C19 4 22 12 22 12" /><path d="M2 12C2 12 5 20 12 20C19 20 22 12 22 12" /><circle cx="12" cy="12" r="3" /></svg></div><div><div className="text-[11px] text-ink-500 mb-1.5 font-medium tracking-wide">AI \\u30b3\\u30f3\\u30b5\\u30eb\\u30bf\\u30f3\\u30c8</div><div className="rounded-2xl rounded-tl-md px-5 py-4 bg-white/[0.03] border border-white/[0.06]"><div className="flex items-center gap-2 text-ink-400 text-sm"><SpinnerIcon className="w-4 h-4" />\\u56de\\u7b54\\u3092\\u751f\\u6210\\u4e2d<LoadingDots /></div></div></div></div>)}<div ref={chatEndRef} /></div>)}
              {chatError && (<div className="flex items-start gap-3 px-4 py-3 mb-4 bg-coral-500/10 border border-coral-400/20 rounded-xl animate-fade-in"><svg viewBox="0 0 20 20" className="w-5 h-5 text-coral-400 flex-shrink-0 mt-0.5" fill="currentColor"><path fillRule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7 4a1 1 0 11-2 0 1 1 0 012 0zm-1-9a1 1 0 00-1 1v4a1 1 0 102 0V6a1 1 0 00-1-1z" clipRule="evenodd" /></svg><p className="text-coral-400 text-sm">{chatError}</p></div>)}
              {chatMessages.length === 0 && (<div className="mb-4"><p className="text-xs text-ink-500 mb-3">\\u4f8b\\u3048\\u3070\\u3053\\u3093\\u306a\\u8cea\\u554f\\u304c\\u3067\\u304d\\u307e\\u3059\\uff1a</p><QuickSuggestions onSelect={(text) => handleChat(text)} disabled={isChatLoading} /></div>)}
              <div className="bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl p-4 shadow-xl shadow-black/10">
                <div className="flex gap-3">
                  <textarea ref={chatInputRef} value={chatInput} onChange={(e) => setChatInput(e.target.value)} onKeyDown={handleChatKeyDown} placeholder="\\u3053\\u306e\\u6226\\u7565\\u306b\\u3064\\u3044\\u3066\\u8cea\\u554f\\u3059\\u308b... (Shift+Enter\\u3067\\u6539\\u884c)" rows={2} className="flex-1 px-4 py-3 bg-ink-950/60 border border-white/[0.08] rounded-xl text-white placeholder:text-ink-500 focus:border-ocean-500/40 focus:bg-ink-950/80 focus:ring-1 focus:ring-ocean-500/20 transition-all duration-200 text-[15px] leading-relaxed resize-none" disabled={isChatLoading} style={{ minHeight: "56px" }} />
                  <button onClick={() => handleChat()} disabled={isChatLoading || !chatInput.trim()} className="self-end px-5 py-3 bg-ocean-500 hover:bg-ocean-400 disabled:bg-ocean-500/30 text-white rounded-xl transition-all duration-200 disabled:cursor-not-allowed shadow-lg shadow-ocean-500/20 hover:shadow-ocean-400/30 disabled:shadow-none">
                    {isChatLoading ? <SpinnerIcon className="w-5 h-5" /> : <svg viewBox="0 0 20 20" className="w-5 h-5" fill="currentColor"><path d="M10.894 2.553a1 1 0 00-1.788 0l-7 14a1 1 0 001.169 1.409l5-1.429A1 1 0 009 15.571V11a1 1 0 112 0v4.571a1 1 0 00.725.962l5 1.428a1 1 0 001.17-1.408l-7-14z" /></svg>}
                  </button>
                </div>
                <p className="text-[11px] text-ink-600 mt-2 px-1">Enter\\u3067\\u9001\\u4fe1 \\u00b7 Shift+Enter\\u3067\\u6539\\u884c \\u00b7 \\u4f1a\\u8a71\\u306e\\u6587\\u8108\\u3092\\u4fdd\\u6301\\u3057\\u3066\\u56de\\u7b54\\u3057\\u307e\\u3059</p>
              </div>
            </section>
          )}

          {!strategy && !isLoading && (
            <section className="pb-20 pt-4">
              <div className="grid sm:grid-cols-3 gap-4">
                {[{ icon: "\\ud83c\\udfaf", title: "\\u8aac\\u5f97\\u304b\\u3089\\u6a5f\\u80fd\\u3078", desc: "\\u5e83\\u544a\\u3067\\u306f\\u306a\\u304f\\u3001\\u9867\\u5ba2\\u306e\\u8ab2\\u984c\\u3092\\u76f4\\u63a5\\u89e3\\u6c7a\\u3059\\u308b\\u30c4\\u30fc\\u30eb\\u3092\\u63d0\\u4f9b" }, { icon: "\\u2699\\ufe0f", title: "\\u52b4\\u50cd\\u304b\\u3089\\u8cc7\\u7523\\u3078", desc: "\\u4eba\\u306e\\u6642\\u9593\\u3067\\u306f\\u306a\\u304f\\u3001\\u81ea\\u52d5\\u5316\\u3055\\u308c\\u305f\\u30b7\\u30b9\\u30c6\\u30e0\\u3067\\u4fa1\\u5024\\u3092\\u5c4a\\u3051\\u308b" }, { icon: "\\ud83d\\udd13", title: "\\u5b8c\\u6210\\u54c1\\u304b\\u3089\\u30d7\\u30ed\\u30bb\\u30b9\\u3078", desc: "\\u958b\\u767a\\u904e\\u7a0b\\u3092\\u516c\\u958b\\u3057\\u3001\\u9867\\u5ba2\\u3092\\u5171\\u72af\\u8005\\u3068\\u3057\\u3066\\u5dfb\\u304d\\u8fbc\\u3080" }].map((item, i) => (
                  <div key={i} className="group p-5 rounded-xl border border-white/[0.04] hover:border-white/[0.08] bg-white/[0.01] hover:bg-white/[0.02] transition-all duration-300">
                    <div className="text-2xl mb-3">{item.icon}</div>
                    <h3 className="text-sm font-medium text-ink-200 mb-1.5">{item.title}</h3>
                    <p className="text-xs text-ink-500 leading-relaxed">{item.desc}</p>
                  </div>
                ))}
              </div>
            </section>
          )}
        </main>

        <footer className="border-t border-white/[0.04] py-6">
          <div className="max-w-4xl mx-auto px-6 text-center">
            <p className="text-xs text-ink-600">\\u00a9 2025 \\u30c1\\u30fc\\u30e0\\u672a\\u6765\\u5f0f \\u2014 Built with AI for strategic thinkers</p>
          </div>
        </footer>
      </div>
    </div>
  );
}
'''
with open('src/app/page.tsx', 'w') as f:
    f.write(content)
PYEOF
echo "✅ src/app/page.tsx"

echo ""
echo "🎉 セットアップ完了！"
echo "次のステップ:"
echo "  1. .env.local の ANTHROPIC_API_KEY を実際のキーに書き換える"
echo "  2. npm run dev でローカルサーバーを起動"
