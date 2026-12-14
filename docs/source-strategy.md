# Source Strategy

## Priority

1. Official company announcements and filings
2. Fixed RSS feeds
3. Credible domestic media
4. Recruitment and talent-market reports
5. Overseas media only for high-impact signals

## Fixed RSS feeds

- QbitAI: `https://www.qbitai.com/feed`
- Leiphone: `https://www.leiphone.com/feed`
- 36Kr: `https://36kr.com/feed`
- Machine Heart: `https://www.jiqizhixin.com/rss`

## Credible domestic media

LatePost, 36Kr, Intelligent Emergence, An Yong, ZimuBang, Caixin, Jiemian, Tencent News Prism, Jiazhi Guangnian, Zhidx, and related industry media.

## Talent-market sources

Maimai, Liepin, BOSS Zhipin, Zhilian, HRoot, HRflag, and public reports from major executive-search firms.

## Overseas sources

The Information, TechCrunch, Reuters, Bloomberg, Financial Times, WSJ, CNBC, and AI Magazine. Use them only when the event affects China AI/tech talent competition, company strategy, or cross-border hiring.

## Failure counting

Count failures by domain:

```text
4 failed queries on news.google.com = 1 failed domain
```

Only stop after 3 distinct failed domains.

## Selection standard

Keep an item only when it includes at least one of:

- A person or role change
- A company organization change
- A clear hiring-demand signal
- A credible AI recruiting product or market change
- A practical BP skill with a reusable prompt
