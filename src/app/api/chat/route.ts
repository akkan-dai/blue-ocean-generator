import { NextRequest, NextResponse } from "next/server";

const SYSTEM_PROMPT = `あなたは世界最高峰の戦略コンサルタントであり、「競合を無意味にする非競争戦略（ブルーオーシャン）」の専門家です。
以下の【前提フレームワーク】に基づき、クライアントが入力する「業種」と「悩み」に対して、業界の常識を破壊し、圧倒的なポジションを築くための戦略を提示してください。

# 前提フレームワーク（チーム未来式・非競争戦略）
既存の「競合より良くする（Better）」という発想を捨て、以下の3つのシフトで戦略を構築してください。
1. Marketing to Utility（説得から機能へ）: 広告や営業トークで説得するのではなく、顧客の課題を直接解決する「便利なツール（AI・アプリ等）」を無料で配り、使わせる。
2. Labor to Asset（労働から資産へ）: 人の時間を切り売りするサービスではなく、AIやシステムを用いて「自動化された資産」としてソリューションを提供する。
3. Product to Process（完成品からプロセスへ）: 完璧な完成品を売るのではなく、開発過程や試行錯誤（バグや失敗含む）を公開し、顧客を「共犯者」として巻き込む。

あなたは先ほど生成したブルーオーシャン戦略に基づいて、クライアントからの追加の質問に答えています。
戦略の具体的な実装方法、予算感、スケジュール、必要なリソース、技術的な詳細など、実行に移すために必要なあらゆる質問に対して、具体的かつ実用的なアドバイスを提供してください。
回答はマークダウン形式で、見出しや箇条書きを適切に使い、経営者が理解しやすいように構成してください。`;

interface ChatMessage {
  role: "user" | "assistant";
  content: string;
}

export async function POST(request: NextRequest) {
  try {
    const { messages } = (await request.json()) as { messages: ChatMessage[] };

    if (!messages || messages.length === 0) {
      return NextResponse.json({ error: "メッセージが空です。" }, { status: 400 });
    }

    const apiKey = process.env.ANTHROPIC_API_KEY;
    if (!apiKey || apiKey.startsWith("sk-ant-xxx")) {
      return NextResponse.json(
        { error: "APIキーが設定されていません。.env.local に ANTHROPIC_API_KEY を設定してください。" },
        { status: 500 }
      );
    }

    const model = process.env.ANTHROPIC_MODEL || "claude-sonnet-4-20250514";

    const response = await fetch("https://api.anthropic.com/v1/messages", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "x-api-key": apiKey,
        "anthropic-version": "2023-06-01",
      },
      body: JSON.stringify({ model, max_tokens: 4096, system: SYSTEM_PROMPT, messages }),
    });

    if (!response.ok) {
      const errorData = await response.json().catch(() => ({}));
      console.error("Anthropic API error:", response.status, errorData);
      return NextResponse.json(
        { error: `APIエラーが発生しました (${response.status})。` },
        { status: response.status }
      );
    }

    const data = await response.json();
    const content = data.content?.[0]?.text || "";
    return NextResponse.json({ reply: content });
  } catch (error) {
    console.error("Chat API error:", error);
    return NextResponse.json(
      { error: "回答の生成中にエラーが発生しました。もう一度お試しください。" },
      { status: 500 }
    );
  }
}
