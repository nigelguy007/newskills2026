# Example: New Video Release Recommendations on a Streaming Platform

## Scenario

**Company:** StreamNest (a mid-sized OTT (over-the-top streaming) platform in Taiwan)  
**Background:** 12 new videos were added this week. They have just entered the database and have no viewing records or ratings at all. Traditional collaborative filtering cannot handle this kind of new-item cold start problem.  
**Requirement:** Generate a personalized recommendation list for user `user_7821` (who has a history of 30 viewed titles), prioritizing suitable titles from the newly released videos.

---

## Analysis

### Phase 1: Build Feature Vectors

Each video is represented by the following features:

| Feature | Type | Example value |
|---------|------|--------|
| `genre` | one-hot (12 classes) | `[1,0,0,1,0,0,0,0,0,0,0,0]` (action, thriller) |
| `language` | one-hot (5 classes) | `[0,1,0,0,0]` (zh-TW) |
| `duration_bucket` | one-hot (3 classes) | `[0,1,0]` (90–120 min) |
| `director_score` | numeric [0,1] | `0.78` (the platform's historical completion rate) |
| `title_tfidf` | TF-IDF (50 dims) | (sparse vector) |

Newly released video `movie_2991` (*Undercurrent* (《暗流》), a 2026 Taiwanese thriller):

```
genre:       [0,0,0,0,0,0,0,0,1,1,0,0]  # mystery, thriller
language:    [0,1,0,0,0]                  # zh-TW
duration:    [0,1,0]                      # 105 min
director:    0.83
tfidf_top5:  偵探(0.41), 謀殺(0.38), 懸疑(0.35), 台北(0.29), 警察(0.22)
```

**Gate passed:** Feature extraction is complete for all 12 new titles, feature dimension = 70.

---

### Phase 2: Build the User Profile (user_7821)

Take the weighted centroid of the 30 viewed titles. Weighting strategy:

- Within the last 90 days: weight × 1.5 (time decay)
- Completed (>85%): weight × 1.3
- Rated ≥ 4 stars: weight × 1.2

**Viewing history summary (top 10 by weight):**

| Video | Genre | Completed | Rating | Final weight |
|------|------|------|------|----------|
| *Silent Plan* (《無聲計劃》) | mystery, thriller | ✓ | 5★ | 2.34 |
| *Night Investigator* (《暗夜搜查官》) | thriller, crime | ✓ | 4★ | 2.08 |
| *The Missing Neighbor* (《失蹤的鄰居》) | mystery, drama | ✓ | 4★ | 1.95 |
| *Endgame* (《終局》) | action, thriller | — | 3★ | 1.00 |
| *Taipei Mystery* (《台北謎案》) | mystery | ✓ | 5★ | 2.34 |
| … | … | … | … | … |

**User Profile Vector (top 5 most prominent dimensions after weighted averaging):**

```
genre_mystery:    0.71
genre_thriller:   0.68
language_zh-TW:   0.84
director_score:   0.75
tfidf_偵探:       0.39
```

---

### Phase 3: Compute Cosine Similarity

Compute the cosine similarity between the user profile and the item vector for each of the 12 new titles:

$$\text{sim}(u, i) = \frac{\vec{u} \cdot \vec{i}}{|\vec{u}||\vec{i}|}$$

| Video | Main genre | Cosine Score |
|------|----------|:------------:|
| *Undercurrent* (《暗流》) (movie_2991) | mystery, thriller | **0.87** |
| *Shadow Hunt* (《獵影》) (movie_2994) | thriller, crime | **0.81** |
| *City in the Fog* (《霧中城》) (movie_2988) | drama, romance | 0.34 |
| *Explosive Court* (《爆裂球場》) (movie_2997) | sports, comedy | 0.18 |
| *Space Odyssey* (《星際漫遊》) (movie_2983) | sci-fi | 0.22 |
| … | … | … |

**Top 3 new-release recommendations:** movie_2991 (0.87), movie_2994 (0.81), movie_2995 (0.76)

**Diversity injection:** user_7821 has 2 documentary viewing records (a slight preference), so movie_2986 (documentary, score 0.51) is forcibly added as the 4th, exploratory recommendation to avoid a purely filter-bubble result.

**Gate passed:** The genre distribution of the Top-4 recommendations is consistent with the user's dominant historical genres (mystery 71%, thriller 68%); 1 exploratory item was added.

---

## Result

```json
{
  "user_id": "user_7821",
  "recommendations": [
    {
      "item_id": "movie_2991",
      "title": "暗流",
      "score": 0.87,
      "matching_features": ["genre:mystery", "genre:thriller", "language:zh-TW", "tfidf:偵探", "director_score:0.83"]
    },
    {
      "item_id": "movie_2994",
      "title": "獵影",
      "score": 0.81,
      "matching_features": ["genre:thriller", "genre:crime", "language:zh-TW"]
    },
    {
      "item_id": "movie_2995",
      "title": "第七個嫌疑人",
      "score": 0.76,
      "matching_features": ["genre:mystery", "language:zh-TW", "tfidf:謀殺"]
    },
    {
      "item_id": "movie_2986",
      "title": "山海之間（紀錄片）",
      "score": 0.51,
      "matching_features": ["genre:documentary", "language:zh-TW"],
      "note": "diversity_injection"
    }
  ],
  "metadata": {
    "method": "content-based",
    "features_used": 70,
    "profile_items": 30,
    "profile_dominant_genre": "mystery (0.71)",
    "temporal_decay_applied": true,
    "new_item_cold_start": true,
    "diversity_injected": 1
  }
}
```

**Conclusion:**  
*Undercurrent* (《暗流》) takes first place with a high score of 0.87, closely matching user_7821's profile of mystery + thriller + Taiwanese productions. Because the approach is content-based, newly released videos can enter the ranking without any viewing history, which solves the new-item cold start problem. The recommendation engine also injects one exploratory documentary, reducing the long-term filter bubble risk.

---

Skipped: the JSON string values (titles, tfidf terms) stay in Chinese because they are data, not prose; the cosine scores are illustrative and not recomputed.
