# Three shapes of public attention, and what each one gets wrong about itself

On the day Queen Elizabeth II died, 8.4 million people opened her Wikipedia page. Eleven days later, on the day of her funeral, a different Wikipedia page peaked: a brand new article called *Death and state funeral of Elizabeth II*, created the moment she died and never read at all before that. Its peak was 223,000 views, about 3 percent of the death-day spike, but it landed on the funeral, not the death.

![Elizabeth II's page peaked on the day she died; the new "Death and state funeral" article peaked eleven days later, on the funeral.](eda_outputs/chart_qe2_dual_peak.png)

If you ask someone what the public did when the queen died, they will tell you we all watched the news, posted on social media, talked about it. The Wikipedia data tells a more specific story. It says we did one thing on day one and a different thing on day eleven. We went to her page when we wanted to remember who she was. We went to the funeral page when we wanted to follow the order of service. The two motivations produced two attention shapes layered on a single event, and any single number you put on "public interest in the death of Elizabeth II" will paper over the difference.

This kind of thing keeps happening if you look at attention data carefully. I went looking for three classic attention shapes in the Wikipedia pageviews record and found that all three behave less like their textbook archetypes than I expected.

## The data

Wikipedia's pageviews API gives you, for any article, the number of times it was opened each day, going back to July 2015. You can filter to user traffic only (stripping out bots, which matters more than people realize), and you can pick any project including the 300-plus language editions. It is one of the few large public sources of behavioral attention data, and it costs nothing to use.

I picked three articles, each meant to embody one of the canonical attention shapes you read about in time-series textbooks:

- A cyclical pattern that recurs every year (Halloween)
- A slow burn that compounds over time (Climate change)
- A sudden spike that decays quickly (Death and state funeral of Elizabeth II, plus the page about Elizabeth II herself)

For each one, I pulled the daily series from July 2015 through May 2026, decomposed it into trend, seasonal, and residual components using STL, and looked at what the shape was actually doing underneath the obvious story.

## The cycle is shrinking

Halloween is the strongest cyclical pattern I have ever pulled out of a public dataset. The article gets about 7,900 views on a typical day, and 562,000 on October 31. The seasonal strength score, which measures how much of the variance is explained by the annual cycle, comes back at 0.97 on a scale from zero to one. That is as cyclical as it gets.

But here is what surprised me. The peak is shrinking. In 2017, the Halloween article had more than a million views on October 31. In 2025, it had 269,000.

![Halloween's annual peak fell 74 percent from 2017 to 2025.](eda_outputs/chart_halloween_peaks.png) That is a 74 percent decline in the cycle's amplitude over eight years. The ratio of peak day to baseline day, which sat at 404 to 1 in 2017, has compressed to 169 to 1 by 2025. The cycle is still real and still huge, but it has been getting visibly smaller every year since the late 2010s.

You could read this two ways. One is that fewer people care about Halloween, which is almost certainly wrong if you watch the candy aisle in October. The more interesting reading is that fewer people use Wikipedia for the seasonal lookup that Halloween triggers. The casual question (what is Halloween, when did it start, what is the deal with Samhain) used to land on the encyclopedia. It now lands somewhere else: the AI overview at the top of a Google search, a TikTok explainer, a quick LLM answer. Wikipedia is no longer where the casual seasonal curiosity goes to be satisfied, even when the curiosity itself is still there.

That tells you something useful about what attention data is and is not measuring. A declining Halloween peak is not a referendum on Halloween. It is a referendum on Wikipedia's role in the question. Any time you read a piece arguing that interest in X is up or down based on Wikipedia traffic, this is the question you should ask first.

## The slow burn became a slow fade

Climate change is the case where I expected the data to confirm a narrative and instead it pushed back. If you had asked me whether public attention to climate change was rising or falling, I would have said rising, with caveats about news cycles. The Wikipedia data does not agree.

The trend, extracted via STL and stripped of the annual cycle, peaked at 5,601 daily views on December 14, 2021, around the closing days of COP26. It has fallen 65 percent since then. By spring 2026, the article averages about 2,000 views a day, lower than at any point since 2015. On a log-linear fit across the full eleven years, public attention to climate change on Wikipedia has been declining at about 2 percent per year.

![Climate change attention peaked in late 2021 and has fallen 65 percent since.](eda_outputs/chart_climate_trend.png)

The residuals also tell a coherent story. The biggest spikes line up with real events almost perfectly: the day after Greta Thunberg's "How dare you" speech at the UN in September 2019, the opening of COP26 in November 2021, the day after Earth Day in April 2023, the strange August 2017 spike that maps to the Charlottesville aftermath. So the data is responsive to what is happening in the world. It is not noise. It is just that the trajectory underneath the events points downward, not upward.

This is the kind of finding that should make a careful researcher pause. There are at least three plausible explanations and they cannot all be true at once. One: people genuinely think about climate change less now than they did in 2021, perhaps because everything from inflation to AI has displaced it from the top of the news diet. Two: people who want to learn about climate change have moved off Wikipedia onto other formats (newsletters, podcasts, video) just as they did for Halloween. Three: the topic has saturated, and the people most likely to read a Wikipedia article about it have already done so. A fourth, harder to test, is that climate-change content has become so politically charged that a Wikipedia article feels like the wrong shape for what people actually want, which is opinion or analysis rather than encyclopedia.

The piece I cannot write from this data alone is which of those four it is. The piece I can write is that the easy version of the story, that public attention to climate has been climbing along with the temperature, is not what the behavioral signal shows. If you wanted to use Wikipedia traffic as a proxy for public concern about climate, the proxy would tell you concern peaked around the year of the IPCC sixth assessment report and has receded since. That is not nothing.

## The spike has two peaks

Which brings me back to the queen. The death of Elizabeth II is the cleanest single event in the dataset, and I went into it expecting the spike-and-decay archetype: a vertical line on the funeral day, an exponential fall off, baseline restored within a month. The data does show decay, and the decay is genuinely fast. The funeral article peaked on September 19, 2022, and lost half its traffic the next day, three quarters within 48 hours, and 90 percent within four days. By a month later, it was down to a few thousand views a day. By a year out, it was running at about 1,200 views per day, roughly 0.5 percent of its peak. The half-life of public attention to a single event is closer to one day than one week.

But the structure of the spike was not what I expected. There were two peaks, on two different articles, separated by eleven days. The page about Elizabeth II herself, which had been getting about 35,000 views per day for years, hit 8.4 million on the day she died, then fell off sharply through the next week. The new article about her death and funeral, which did not exist until that day, climbed slowly through the eleven-day mourning period and peaked on the funeral itself, then collapsed.

What this tells you is that "the spike" is not a single object. It is two motivations producing two curves. One motivation is recognition: she was a fixture of the world, she has died, who exactly was she, what were the dates and the relationships and the constitutional details. People go to the page about the person, and they go to it the moment they hear the news. The other motivation is procedural: there is a funeral happening, a tradition many of us have never seen, what is the order, what music plays, who walks where. People go to the page about the event, and they go to it when the event is actually happening.

If you measured "public attention to the death of Queen Elizabeth II" as a single number on a single day, you would miss this. You might measure the bigger of the two peaks and call it the answer. You might integrate over the whole period and get an average. Either move would erase the structure that is the most interesting thing about the event.

## What attention data measures, and what it does not

The throughline across these three cases is that the obvious shape misleads. The cycle is shrinking. The slow burn faded. The spike has two peaks. The textbook archetype fits well enough at first glance and then gives way to something more specific the moment you look closer.

![Three Wikipedia articles, three shapes that all behave less tidily than the textbook.](eda_outputs/chart_three_shapes_summary.png)

The deeper observation is about what Wikipedia traffic actually measures. It is not opinion. It is not concern. It is not engagement, in the sense that platform analytics use the word. It is something narrower and more useful: the moment a person has a question they think an encyclopedia might answer. That is a different signal from the ones we usually rely on, and it has different blind spots. It rises when people want to learn and falls when their curiosity moves to other formats. It distinguishes between knowing who someone was and knowing what their funeral involved. It is sensitive to news cycles but not perfectly aligned with them, because news consumption and learning consumption are not the same act.

For anyone doing public research, that distinction matters. If you want to know what the public believes about climate change, you ask people, and you carry the survey caveats. If you want to know when public curiosity about climate change spiked, you look at search trends, with their own selection effects. If you want to know when people went somewhere to read more, you look at Wikipedia. The three measures answer related but different questions, and getting which one fits which question right is a research design problem before it is a data problem.

The mistake I see most often is treating any one of these signals as if it speaks for "the public." Wikipedia is fifty million distinct visitors a day in the United States alone, but the people who land on Wikipedia for any given article are not a representative slice of public opinion on that topic. They are a self-selected slice of people whose curiosity took a particular shape on a particular day. That is a real population, worth studying carefully, but it is not the population we usually mean when we say "public attention." Behavioral data is precise about what it measured and ambiguous about what it represents, and the ambiguity does not go away because the dataset is large.

So when someone next sends you a chart of Wikipedia views and says public interest in X is rising or falling, the better question is not whether the chart is right. The chart is probably right about Wikipedia. The question is what role Wikipedia is playing in the public's relationship with X this year, compared to last, and whether that role is changing underneath the trend. Sometimes the cycle is shrinking because the topic is shrinking. Sometimes it is shrinking because the encyclopedia is no longer where the question goes. Telling the two apart is the work.

---

*Data source: Wikimedia REST Pageviews API, en.wikipedia.org, agent=user, 2015-07-01 through 2026-05-05. Analysis used STL decomposition for trend and seasonal extraction. Code and notebooks are linked at the end of this post.*
