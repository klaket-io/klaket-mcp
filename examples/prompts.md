# Example prompts for the Klaket MCP server

With any tool that generates something, the assistant first shows you the price. It only goes ahead when you say yes.

## Klaket Swap Pro (swap anything in your own video)

- "Here is my video (link) and 2 photos of my product (links). With Klaket Swap Pro, put my bottle in her hand instead
  of the green one. Show me the preview first, and tell me the price of the video."
- "Change the grey hoodie into the red leather jacket in this photo. Keep everything else."
- "Move this clip to a beach at sunset, warm light. The woman and the chair stay."
- "Replace the presenter with the person in these 2 photos (it's me). Same moves, same voice."
- "The preview is almost right. The label should face the camera. Fix only that."

Until the Swap Pro tools are live, the assistant uses `swap_object_in_video`, or gives you the link to the Swap Pro
web app.

## Video ads

- "Save this product: 'NUVA serum', real description: …, photos: (links)." → `create_product`
- "Make a 15-second UGC ad in English for NUVA with a woman talking to camera, style review, 9:16." → `create_video`
- "Change scene 2 to say 'no sticky feeling'." → `update_video_scene`
- "Looks good, make the video." → `render_video`
- "Now make 4 Instagram posts and a landing page for it." → `create_posts`, `create_landing_page`

## AI video and images

- "Animate this product photo: slow orbit, soft studio light, 6 seconds, 9:16, cheapest engine." → `create_ai_video`
  with `grok`
- "A 10-second cinematic shot of a surfer at golden hour, with Kling 3 at 1080p. How much?" → `create_ai_video`
- "Make 4 images of my sneakers on wet city streets at night, Nano Banana 2.1." → `create_image`

## Music

- "A 60-second pop jingle in Brazilian Portuguese for 'Padaria Sol', fresh bread every morning." → `create_song`

## Account

- "How many Klaket credits do I have, and what does a 10-second Swap Pro video cost?" → `get_account`, `estimate_cost`
- "Show me every Klaket price." → `get_pricing`
- "Is my video ready?" → `get_job`, `list_jobs`
- "What did I make this week?" → `list_recent_work`
