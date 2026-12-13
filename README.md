# Gnome Tavern On-Chain Quest Board (Gno.land)

A Gno.land realm (`r/tavern`) implementing a decentralized quest & reputation board for the **Gnome Tavern Hackathon | Gno.land**.

## Features
- `PostQuest(title, reward)`: Creates an on-chain tavern quest.
- `CompleteQuest(id)`: Claims quest completion and increments caller reputation in an AVL tree.
- `Render(path)`: Renders live Markdown state directly on `gno.land`.

## License
MIT
