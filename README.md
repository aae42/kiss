# Kiss

A stupidly simple blog theme for Hugo, maintained as a fork of [ribice/kiss](https://github.com/ribice/kiss), which is itself a fork of [Hemingway](https://github.com/tanksuzuki/hemingway).

This fork is updated for current Hugo and is meant to be installed as a Hugo Module. It requires Hugo 0.158 or later and Go.

![](https://github.com/ribice/kiss/blob/master/images/screenshot.png)

## Getting Started

From your site's root directory:

```bash
hugo mod init github.com/you/your-site   # skip if you already have a go.mod
hugo mod get github.com/aae42/kiss
```

Then add this to your `hugo.toml`:

```toml
[module]
  [[module.imports]]
    path = "github.com/aae42/kiss"
```

Run `hugo server` and open http://localhost:1313.

To update the theme later:

```bash
hugo mod get -u github.com/aae42/kiss
```

## Site Configuration

Take a look in the [exampleSite](https://github.com/aae42/kiss/tree/master/exampleSite) folder.

This directory contains an example config file and the content for the demo.
It serves as an example setup for your documentation.

Copy the settings you want into your site's config file.

__[config.toml](https://github.com/aae42/kiss/blob/master/exampleSite/config.toml)__:

```toml
baseurl = "https://example.com"
languageCode = "en"
title = "Hugo Kiss theme"
copyright = "&copy; <a href=\"https://github.com/ribice\">Emir Ribic</a> 2017"
disqusShortname = "shortname"
googleAnalytics = ""
pagination.pagerSize = 5 # Number of posts per page
enableRobotsTXT = true

[params.rss] # Adding this tag enables RSS feed
includeContent = true # Full post content in the RSS feed (default true; false: summary only)
authorName = "Emir Ribic" # Author full name
authorEmail = "ribice@gmail.com" # Author email

[params.assets]
customCSS = ["css/custom.css"]
googleFonts = []

[params.info]
adsense = "" # Adsense ID (ID only, without ca-pub-)
enableSocial = true # Adds OpenGraph and Twitter cards
homeTitle = "" # Title for home page
poweredby = true # Adds powered by hugo and kiss below Copyright
related = true # Includes related articles at the bottom of the article
codeCopy = true # Add copy button above code blocks
taxonomiesCount = true # Add taxonomies count


[markup]
  [markup.highlight]
    noClasses = false  # use classes + shipped chroma.css for syntax colors

[params.features]
disqusOnDemand = true  # Load Disqus comments on click
mathjax = false
katex = false


[params.opengraph.facebook]
admins = [] # array of Facebook IDs
appID = ""
pageID = ""

[params.opengraph.twitter]
page = "" # Twitter Page username. If not set, params.social.twitter will be used.

[params.social]
mastodon = "mastodon.instance/@ribice"
twitter = "ribicemir"
github = "ribice"
email = "ribice@gmail.com"
linkedin = "ribice"
facebook = "ribice"
instagram = ""
codepen = ""
codeberg = ""
rss = "index.xml" # Add this to show RSS button in social.

[params.social.config]
platforms = ["github","facebook","twitter","instagram","email","codepen","linkedin"]

[params.matomoAnalytics]
siteID = 1
rootURL = "//matomo.example.com/"

[params.fathomAnalytics]
rootURL = "//fathom.example.com/"

[params.hotjarAnalytics]
hjid = 1

[params.plausibleAnalytics]
domain = ribice.ba

[taxonomies]
tag ="tags"

[blackfriday]
hrefTargetBlank = true
```

To change color of titles, add in static/css/custom.css

```css
.content h1,
.content h2,
.content h3,
.content h4,
.content h5,
.content h6 {
    color: #F52AA3; // Custom Color
}
```

To align images, add #c for center, #r/l for right/left.

```md
![](/img/1/image.jpg#c)
```

#### Changing Social Menu Icons Order

If you want to change the order of the social menu icons, modify the `[params.social.config]` section of your `config.toml` file:

```toml
[params.social.config]
platforms = ["github","facebook","mastodon","twitter","instagram","email","codepen","linkedin"]
```

The social menu icons will appear in the order you specify in the `platforms` array.

## Add sections
Links can be added to the navbar (below the blog name and social links).
There are two positions:

- `[params.sections_left]` that will add links in the left side (under the blog title)
- `[params.sections_right]` that will add links in the right side (under the social links)

```toml
[params.sections_left]
"/special-page" = "Special page"
"https://example.com" = "Example"

[params.sections_right]
"http://example.com/special-page" = "Example"
```

## Favicons, Browserconfig, Manifest

It is recommended to put your own favicons

- `apple-touch-icon.png` (180x180)
- `favicon-32x32.png` (32x32)
- `favicon-16x16.png` (16x16)
- `mstile-150x150.png` (150x150)
- `android-chrome-192x192.png` (192x192)
- `android-chrome-512x512.png` (512x512)

in `/static` directory. They're easily created via [Favicon Generator](https://realfavicongenerator.net/).

Customize `browserconfig.xml` and `site.webmanifest` to set `theme-color` and `background-color` for example.

## Dark Mode

The theme follows the OS color scheme, via `static/css/dark.css`. The shipped `static/css/chroma.css` handles syntax highlighting per mode, so it also needs Hugo's `markup.highlight.noClasses = false`.

## Related Articles

To include related articles in the bottom of the content, set params.info.related to true.
By default up to 5 articles will be shown (can be changed by cloning related.html) and only older ones.

To change the behaviour of how related articles are generated, check [official docs on Related Content](https://gohugo.io/content-management/related/).

## Disqus Comments

Hugo has a built-in support for [Disqus comments](https://gohugo.io/content-management/comments/#configure-disqus).
In order to speed up your site full loading time you could load comments only after visitor
requests them via clicking on the "Show comments" button. Use the following in the configuration to enable
on demand loading:

```toml
[params.features]
disqusOnDemand = true
```

## Single Page Configuration

```
tags: ["Android", "Apple", "iPhone"] # Adds tags to the post
image: https://example.com/img/1/image.jpg # Cover used for OpenGraph and Twitter Cards
css: https://example.com/css/pagestyle.css # Include additional CSS stylesheet
js: https://example.com/js/script.js # Include JS file
adsenseTop: true # If adsense property is set (params.info.adsense) include an ad above content
adsenseBottom: true # If adsense property is set (params.info.adsense) include an ad below content
hidden: true # If true, page will not be shown in the list view
```

## License

Kiss is licensed under the MIT license. Check the [LICENSE](LICENSE.md) file for details.

The following resources are included in the theme:

- [Feather](https://feather.netlify.com/) by Cole Bemis - Licensed under the [MIT License](https://github.com/colebemis/feather/blob/master/LICENSE).

## Author

[Emir Ribic](https://dev.ribic.ba)
