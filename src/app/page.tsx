"use client";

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
    .replace(/\*\*\*(.+?)\*\*\*/g, "<strong><em>$1</em></strong>")
    .replace(/\*\*(.+?)\*\*/g, "<strong>$1</strong>")
    .replace(/\*(.+?)\*/g, "<em>$1</em>")
    .replace(/`(.+?)`/g, "<code>$1</code>")
    .replace(/^&gt; (.+)$/gm, "<blockquote>$1</blockquote>")
    .replace(/^---$/gm, "<hr />")
    .replace(/\n\n/g, "</p><p>")
    .replace(/^[-•] (.+)$/gm, "<li>$1</li>")
    .replace(/^\d+\. (.+)$/gm, "<li>$1</li>");
    html = html.replace(/(<li>[\s\S]*?<\/li>)(\s*<li>[\s\S]*?<\/li>)*/g, (match) => `<ul>${match}</ul>`);
  html = `<p>${html}</p>`;
  html = html
    .replace(/<p>\s*<\/p>/g, "")
    .replace(/<p>\s*(<h[1-3]>)/g, "$1")
    .replace(/(<\/h[1-3]>)\s*<\/p>/g, "$1")
    .replace(/<p>\s*(<ul>)/g, "$1")
    .replace(/(<\/ul>)\s*<\/p>/g, "$1")
    .replace(/<p>\s*(<hr \/>)/g, "$1")
    .replace(/(<hr \/>)\s*<\/p>/g, "$1")
    .replace(/<p>\s*(<blockquote>)/g, "$1")
    .replace(/(<\/blockquote>)\s*<\/p>/g, "$1");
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
        <div className="text-[11px] text-ink-500 mb-1.5 font-medium tracking-wide">{isUser ? "あなた" : "AI コンサルタント"}</div>
        <div className={`rounded-2xl px-5 py-4 ${isUser ? "bg-ocean-500/15 border border-ocean-500/20 text-ink-200 rounded-tr-md" : "bg-white/[0.03] border border-white/[0.06] rounded-tl-md"}`}>
          {isUser ? <p className="text-[15px] leading-relaxed whitespace-pre-wrap">{message.content}</p> : <MarkdownRenderer content={message.content} />}
        </div>
      </div>
    </div>
  );
}

function QuickSuggestions({ onSelect, disabled }: { onSelect: (text: string) => void; disabled: boolean }) {
  const suggestions = ["案Bを具体的に実装するには？", "必要な予算と期間を教えて", "最初の1ヶ月のロードマップを作って", "必要な人材やスキルは？"];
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
    if (!industry.trim() || !problem.trim()) { setError("業種と悩みの両方を入力してください。"); return; }
    setError(""); setStrategy(""); setChatMessages([]); setChatError(""); setIsLoading(true);
    try {
      const response = await fetch("/api/generate", {
        method: "POST", headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ industry: industry.trim(), problem: problem.trim() }),
      });
      const data = await response.json();
      if (!response.ok) throw new Error(data.error || "エラーが発生しました。");
      setStrategy(data.strategy);
      setTimeout(() => { resultRef.current?.scrollIntoView({ behavior: "smooth", block: "start" }); }, 100);
    } catch (err) {
      setError(err instanceof Error ? err.message : "戦略の生成中にエラーが発生しました。");
    } finally { setIsLoading(false); }
  };

  const handleChat = useCallback(async (inputText?: string) => {
    const text = inputText ?? chatInput;
    if (!text.trim() || isChatLoading) return;
    setChatInput(""); setChatError("");
    const initialUserMsg: ChatMessage = { role: "user", content: `【業種】${industry}\n【現在の悩み】${problem}\n\n上記のクライアント情報に基づいて、非競争戦略（ブルーオーシャン戦略）を生成してください。` };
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
      if (!response.ok) throw new Error(data.error || "エラーが発生しました。");
      setChatMessages((prev) => [...prev, { role: "assistant", content: data.reply }]);
    } catch (err) {
      setChatError(err instanceof Error ? err.message : "回答の生成に失敗しました。");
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
                <h1 className="font-display text-lg tracking-tight text-white leading-none">ブルーオーシャン・ジェネレーター</h1>
                <p className="text-[11px] text-ink-400 tracking-widest uppercase mt-0.5 font-body">by チーム未来式</p>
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
                非競争戦略フレームワーク
              </div>
              <h2 className="font-display text-4xl sm:text-5xl lg:text-[3.5rem] text-white leading-[1.1] tracking-tight mb-5">競合を、<span className="text-ocean-400 italic">無意味</span>にする。</h2>
              <p className="text-ink-300 text-base sm:text-lg max-w-xl mx-auto leading-relaxed font-light">あなたの業種と悩みを入力するだけで、<br className="hidden sm:block" />AIが独自のブルーオーシャン戦略を生成します。</p>
            </div>
          </section>

          <section className="pb-8">
            <div className="bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl p-6 sm:p-8 shadow-2xl shadow-black/20">
              <div className="grid gap-6">
                <div>
                  <label htmlFor="industry" className="block text-sm font-medium text-ink-200 mb-2"><span className="inline-flex items-center gap-2"><svg viewBox="0 0 20 20" className="w-4 h-4 text-ocean-400" fill="currentColor"><path fillRule="evenodd" d="M4 4a2 2 0 012-2h8a2 2 0 012 2v12a1 1 0 110 2h-3a1 1 0 01-1-1v-2a1 1 0 00-1-1H9a1 1 0 00-1 1v2a1 1 0 01-1 1H4a1 1 0 110-2V4zm3 1h2v2H7V5zm2 4H7v2h2V9zm2-4h2v2h-2V5zm2 4h-2v2h2V9z" clipRule="evenodd" /></svg>業種</span></label>
                  <input type="text" id="industry" value={industry} onChange={(e) => setIndustry(e.target.value)} placeholder="例: 個人経営の歯科クリニック" className="w-full px-4 py-3 bg-ink-950/60 border border-white/[0.08] rounded-xl text-white placeholder:text-ink-500 focus:border-ocean-500/40 focus:bg-ink-950/80 focus:ring-1 focus:ring-ocean-500/20 transition-all duration-200 text-[15px]" disabled={isLoading} />
                </div>
                <div>
                  <label htmlFor="problem" className="block text-sm font-medium text-ink-200 mb-2"><span className="inline-flex items-center gap-2"><svg viewBox="0 0 20 20" className="w-4 h-4 text-ocean-400" fill="currentColor"><path fillRule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-8-3a1 1 0 00-.867.5 1 1 0 11-1.731-1A3 3 0 0113 8a3.001 3.001 0 01-2 2.83V11a1 1 0 11-2 0v-1a1 1 0 011-1 1 1 0 100-2zm0 8a1 1 0 100-2 1 1 0 000 2z" clipRule="evenodd" /></svg>現在の悩み</span></label>
                  <textarea id="problem" value={problem} onChange={(e) => setProblem(e.target.value)} placeholder="例: 近隣に大手チェーンの歯科医院が開業し、価格競争に巻き込まれている。" rows={4} className="w-full px-4 py-3 bg-ink-950/60 border border-white/[0.08] rounded-xl text-white placeholder:text-ink-500 focus:border-ocean-500/40 focus:bg-ink-950/80 focus:ring-1 focus:ring-ocean-500/20 transition-all duration-200 text-[15px] leading-relaxed" disabled={isLoading} />
                </div>
                {error && (<div className="flex items-start gap-3 px-4 py-3 bg-coral-500/10 border border-coral-400/20 rounded-xl animate-fade-in"><svg viewBox="0 0 20 20" className="w-5 h-5 text-coral-400 flex-shrink-0 mt-0.5" fill="currentColor"><path fillRule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7 4a1 1 0 11-2 0 1 1 0 012 0zm-1-9a1 1 0 00-1 1v4a1 1 0 102 0V6a1 1 0 00-1-1z" clipRule="evenodd" /></svg><p className="text-coral-400 text-sm">{error}</p></div>)}
                <button onClick={handleGenerate} disabled={isLoading} className="group relative w-full py-4 bg-ocean-500 hover:bg-ocean-400 disabled:bg-ocean-500/50 text-white font-medium rounded-xl transition-all duration-300 text-[15px] tracking-wide shadow-lg shadow-ocean-500/20 hover:shadow-ocean-400/30 disabled:shadow-none disabled:cursor-not-allowed overflow-hidden">
                  {isLoading ? (<span className="inline-flex items-center gap-3"><SpinnerIcon />戦略を生成中<LoadingDots /></span>) : (<span className="inline-flex items-center gap-2">{strategy ? "戦略を再生成する" : "戦略を生成する"}<svg viewBox="0 0 20 20" className="w-5 h-5 group-hover:translate-x-0.5 transition-transform" fill="currentColor"><path fillRule="evenodd" d="M10.293 3.293a1 1 0 011.414 0l6 6a1 1 0 010 1.414l-6 6a1 1 0 01-1.414-1.414L14.586 11H3a1 1 0 110-2h11.586l-4.293-4.293a1 1 0 010-1.414z" clipRule="evenodd" /></svg></span>)}
                  {isLoading && <div className="absolute inset-0 loading-shimmer opacity-30" />}
                </button>
              </div>
            </div>
          </section>

          {isLoading && (<section className="pb-8 animate-fade-in"><div className="bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl p-6 sm:p-8"><div className="space-y-4"><div className="h-6 w-3/4 loading-shimmer rounded-lg" /><div className="h-4 w-full loading-shimmer rounded-lg" /><div className="h-4 w-5/6 loading-shimmer rounded-lg" /><div className="h-4 w-2/3 loading-shimmer rounded-lg" /></div><div className="flex items-center justify-center gap-2 mt-8 text-ink-400 text-sm"><SpinnerIcon className="w-4 h-4" />AIが最適な非競争戦略を分析しています...</div></div></section>)}

          {strategy && !isLoading && (
            <section ref={resultRef} className="pb-8 animate-slide-up">
              <div className="flex items-center gap-3 mb-4"><div className="h-px flex-1 bg-gradient-to-r from-transparent via-ocean-500/30 to-transparent" /><span className="text-xs font-medium text-ocean-400 tracking-widest uppercase">Generated Strategy</span><div className="h-px flex-1 bg-gradient-to-r from-transparent via-ocean-500/30 to-transparent" /></div>
              <div className="relative bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl overflow-hidden">
                <div className="h-[2px] bg-gradient-to-r from-ocean-500 via-ocean-400 to-ocean-600" />
                <div className="p-6 sm:p-8 lg:p-10"><MarkdownRenderer content={strategy} /></div>
                <div className="border-t border-white/[0.06] px-6 sm:px-8 py-4 flex items-center justify-between">
                  <p className="text-xs text-ink-500">Powered by Claude AI × チーム未来式フレームワーク</p>
                  <button onClick={() => navigator.clipboard.writeText(strategy)} className="inline-flex items-center gap-1.5 text-xs text-ink-400 hover:text-ocean-400 transition-colors"><svg viewBox="0 0 20 20" className="w-4 h-4" fill="currentColor"><path d="M8 3a1 1 0 011-1h2a1 1 0 110 2H9a1 1 0 01-1-1z" /><path d="M6 3a2 2 0 00-2 2v11a2 2 0 002 2h8a2 2 0 002-2V5a2 2 0 00-2-2 3 3 0 01-3 3H9a3 3 0 01-3-3z" /></svg>コピー</button>
                </div>
              </div>
            </section>
          )}

          {strategy && !isLoading && (
            <section className="pb-20">
              <div className="flex items-center gap-3 mb-6"><div className="h-px flex-1 bg-gradient-to-r from-transparent via-white/[0.08] to-transparent" /><span className="inline-flex items-center gap-2 text-xs font-medium text-ink-300 tracking-widest uppercase"><svg viewBox="0 0 20 20" className="w-4 h-4 text-ocean-400" fill="currentColor"><path fillRule="evenodd" d="M18 10c0 3.866-3.582 7-8 7a8.841 8.841 0 01-4.083-.98L2 17l1.338-3.123C2.493 12.767 2 11.434 2 10c0-3.866 3.582-7 8-7s8 3.134 8 7zM7 9H5v2h2V9zm8 0h-2v2h2V9zM9 9h2v2H9V9z" clipRule="evenodd" /></svg>戦略について深掘りする</span><div className="h-px flex-1 bg-gradient-to-r from-transparent via-white/[0.08] to-transparent" /></div>
              {chatMessages.length > 0 && (<div className="space-y-6 mb-6">{chatMessages.map((msg, i) => (<ChatBubble key={i} message={msg} isLast={i === chatMessages.length - 1} />))}{isChatLoading && (<div className="flex gap-3 animate-fade-in"><div className="flex-shrink-0 w-8 h-8 rounded-lg flex items-center justify-center bg-white/[0.06] text-ink-300"><svg viewBox="0 0 24 24" className="w-4 h-4" fill="none" stroke="currentColor" strokeWidth="2"><path d="M2 12C2 12 5 4 12 4C19 4 22 12 22 12" /><path d="M2 12C2 12 5 20 12 20C19 20 22 12 22 12" /><circle cx="12" cy="12" r="3" /></svg></div><div><div className="text-[11px] text-ink-500 mb-1.5 font-medium tracking-wide">AI コンサルタント</div><div className="rounded-2xl rounded-tl-md px-5 py-4 bg-white/[0.03] border border-white/[0.06]"><div className="flex items-center gap-2 text-ink-400 text-sm"><SpinnerIcon className="w-4 h-4" />回答を生成中<LoadingDots /></div></div></div></div>)}<div ref={chatEndRef} /></div>)}
              {chatError && (<div className="flex items-start gap-3 px-4 py-3 mb-4 bg-coral-500/10 border border-coral-400/20 rounded-xl animate-fade-in"><svg viewBox="0 0 20 20" className="w-5 h-5 text-coral-400 flex-shrink-0 mt-0.5" fill="currentColor"><path fillRule="evenodd" d="M18 10a8 8 0 11-16 0 8 8 0 0116 0zm-7 4a1 1 0 11-2 0 1 1 0 012 0zm-1-9a1 1 0 00-1 1v4a1 1 0 102 0V6a1 1 0 00-1-1z" clipRule="evenodd" /></svg><p className="text-coral-400 text-sm">{chatError}</p></div>)}
              {chatMessages.length === 0 && (<div className="mb-4"><p className="text-xs text-ink-500 mb-3">例えばこんな質問ができます：</p><QuickSuggestions onSelect={(text) => handleChat(text)} disabled={isChatLoading} /></div>)}
              <div className="bg-[#0c1220]/80 backdrop-blur-xl border border-white/[0.06] rounded-2xl p-4 shadow-xl shadow-black/10">
                <div className="flex gap-3">
                  <textarea ref={chatInputRef} value={chatInput} onChange={(e) => setChatInput(e.target.value)} onKeyDown={handleChatKeyDown} placeholder="この戦略について質問する... (Shift+Enterで改行)" rows={2} className="flex-1 px-4 py-3 bg-ink-950/60 border border-white/[0.08] rounded-xl text-white placeholder:text-ink-500 focus:border-ocean-500/40 focus:bg-ink-950/80 focus:ring-1 focus:ring-ocean-500/20 transition-all duration-200 text-[15px] leading-relaxed resize-none" disabled={isChatLoading} style={{ minHeight: "56px" }} />
                  <button onClick={() => handleChat()} disabled={isChatLoading || !chatInput.trim()} className="self-end px-5 py-3 bg-ocean-500 hover:bg-ocean-400 disabled:bg-ocean-500/30 text-white rounded-xl transition-all duration-200 disabled:cursor-not-allowed shadow-lg shadow-ocean-500/20 hover:shadow-ocean-400/30 disabled:shadow-none">
                    {isChatLoading ? <SpinnerIcon className="w-5 h-5" /> : <svg viewBox="0 0 20 20" className="w-5 h-5" fill="currentColor"><path d="M10.894 2.553a1 1 0 00-1.788 0l-7 14a1 1 0 001.169 1.409l5-1.429A1 1 0 009 15.571V11a1 1 0 112 0v4.571a1 1 0 00.725.962l5 1.428a1 1 0 001.17-1.408l-7-14z" /></svg>}
                  </button>
                </div>
                <p className="text-[11px] text-ink-600 mt-2 px-1">Enterで送信 · Shift+Enterで改行 · 会話の文脈を保持して回答します</p>
              </div>
            </section>
          )}

          {!strategy && !isLoading && (
            <section className="pb-20 pt-4">
              <div className="grid sm:grid-cols-3 gap-4">
                {[{ icon: "🎯", title: "説得から機能へ", desc: "広告ではなく、顧客の課題を直接解決するツールを提供" }, { icon: "⚙️", title: "労働から資産へ", desc: "人の時間ではなく、自動化されたシステムで価値を届ける" }, { icon: "🔓", title: "完成品からプロセスへ", desc: "開発過程を公開し、顧客を共犯者として巻き込む" }].map((item, i) => (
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
            <p className="text-xs text-ink-600">© 2025 チーム未来式 — Built with AI for strategic thinkers</p>
          </div>
        </footer>
      </div>
    </div>
  );
}