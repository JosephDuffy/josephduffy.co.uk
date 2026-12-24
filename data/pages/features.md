---
title: Features of josephduffy.co.uk
description: Website features including Tor access, WebFinger, and blog feeds
---

# Features

This website has a lot of small and silly features, most of which were implemented so I could learn
more about the technology or because I thought it would be fun.

## Tor

Arguably the most unnecessary feature is that this website is available on Tor at
[josephdepqbvoq7tm7uvynwmsji4354zmd3yp3rrtc245rilvq4ixayd.onion][tor].
I used [mkp224o](https://github.com/cathugger/mkp224o) to generate a vanity address with the
“josephd” prefix.

## WebFinger

This website responds to WebFinger requests at /.well-known/webfinger. The lookup tool on
[webfinger.net](https://webfinger.net/) can be used to see that this links to
<a href="https://mastodon.social/@josephduffy" rel="me">my Mastodon profile</a>.

## Various Feed Formats

Thanks to the [feed npm package](https://github.com/jpmonette/feed) blog posts on this
website are available in [RSS](/rss.xml), [Atom](/atom.xml), and [JSON Feed](/feed.json) formats.

[tor]: http://josephdepqbvoq7tm7uvynwmsji4354zmd3yp3rrtc245rilvq4ixayd.onion
