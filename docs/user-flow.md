# Listener flow

The flow the prototype implements, screen by screen. Screen ids match the `id="s-NAME"`
sections and the `vName()` render functions in `index.html`.

## Onboarding

```
splash ──► auth ──► howto (×3) ──► role ──► moods ──► home
   │         │                       │
   │         └─ guest ───────────────┘
   └─ returning user with saved state ──────────────► home
```

| Screen | id | What happens |
|---|---|---|
| Splash | `splash` | Logo, one line, Create account / Log in |
| Sign-up / log-in | `auth` | Name, email, password, with real validation. Guest entry skips it |
| How it works | `howto` | Three pages: nothing is ranked, Spin picks one artist, communities are the point |
| Role | `role` | Listener or Artist. Changes the home screen; switchable later in Profile |
| Moods | `moods` | Chip cloud, minimum three. This is the only input that shapes discovery |

## Main app

Four tabs: Home, Search, Community, Profile.

```
home ──► spin ──► artist ──► acom (artist community)
  │                 ▲  │
search ─────────────┘  └──► player
  │
community ──► acom
  │     └──► gigs (calendar / upcoming / all)
  │     └──► csearch (hashtags and communities)
  │
profile ──► edit
```

| Screen | id | What happens |
|---|---|---|
| Home | `home` | Mood-matched artists, Spin card, new this week, gigs near you |
| Artist home | `home` (artist role) | Listener and member counts, post to your community, next gig |
| Spin | `spin` | Wheel of covers, centre button, random pick from the mood pool, result card |
| Search | `search` | Live text filter, mood chips, genre tiles |
| Artist | `artist` | Cover, stats, Follow, Join community, tracks, shuffle play, next gig |
| Community | `community` | Hashtag chips, Everything / Videos / Live gigs, mixed feed, sidebar |
| Artist community | `acom` | Banner, stats, join, composer for members, gigs, posts, videos |
| Gigs | `gigs` | My calendar with a week strip, Upcoming from your scene, All gigs |
| Community search | `csearch` | Hashtags and a list of communities |
| Profile | `profile` | Stats, saved artists, moods, role switch, log out |
| Edit profile | `edit` | Avatar, name, handle, bio, moods, notification toggles |
| Player | `player` | Cover, seek, shuffle, previous/next, queue |

## The two moments the A/B test is about

1. **Reaching an artist page.** Three routes compete: Spin, Search, and the mood row on
   Home. Which one a listener uses first is the thing variant A/B 1 changes.
2. **Entering a community.** A listener can land on the public feed or on their own
   communities. That is variant A/B 2.

Everything else in the flow is held constant between variants.
