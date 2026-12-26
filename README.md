# Wallu Telegram

> [!IMPORTANT]
> **This project is no longer maintained, and the hosted bot (@WalluChatBot) stops on January 18, 2027.** You can still run your own copy with your Wallu
> API key (see [Self-hosting](#self-hosting-prerequisites)), use it as a reference for the [Wallu API](https://docs.wallubot.com/docs/api-developers/api) or
> fork it. It won't get updates or fixes.

A Telegram bot that integrates with [Wallu](https://wallubot.com) to provide intelligent support responses in your Telegram chats and groups. The bot uses
Wallu's API to process messages and generate helpful responses.

## Features

- 👥 Works in both private chats and group conversations
- 🤖 No need to mention the bot for responses (though you can mention it)
- ⚡ Easy setup process
- 🐳 Docker-based deployment

## Available Commands

- `/wallu_help` - Shows help information
- `/wallu_setup` - Configure the bot (admin only)
- `/wallu_status` - Check bot status (admin only)
- `/wallu_remove` - Remove configuration (admin only)

## Bot Configuration

1. [Start your own copy of the bot](#self-hosting-prerequisites) and add it to your Telegram chat/group
2. Get your Wallu API key from [panel.wallubot.com/addons](https://panel.wallubot.com/addons)
3. Use the `/wallu_setup` command to configure the bot (admin only). Use this command in the group/chat where you want Wallu to be active.
4. Follow the bot's instructions to complete the setup.
5. By default, it uses your server default settings. You can configure Telegram groups in the channels page.

**Note:** make sure the bot has enough permissions in the Telegram group. It should have access to messages (says "has access to messages") and permission to
send messages. Click members -> Wallu -> User permissions.

## Self-hosting Prerequisites

- Docker and Docker Compose installed on your system
- A Telegram Bot Token (get it from [@BotFather](https://t.me/BotFather)). To answer in groups without being mentioned, turn the bot's privacy mode off
  there too (`/setprivacy` -> Disable), before adding it to the group
- A Wallu API key (get it from [Wallu Panel](https://panel.wallubot.com/addons))

## Self-hosting Quick Start

1. Clone this repository

```bash
git clone https://github.com/toppev/wallu-telegram
cd wallu-telegram
```

2. Set up environment variables

```bash
cp .env.example .env
```

3. Edit the `.env` file with your credentials:

```
TELEGRAM_BOT_TOKEN=your_telegram_bot_token
# Use this to generate a new one: openssl rand -hex 16 
ENCRYPTION_KEY=dc038a7a3ef079e34d9825ffdbaab51b
```

<details>
  <summary>Why encryption key</summary>
Used to store the API key (and possibly other things in the future).
Yes, I know having it in .env next to the SQLite DB is not ideal (this feature is mainly meant for the Wallu's own production instance + avoid having the API keys unencrypted in backups)
</details>

4. Start the bot:
    - For development:
   ```bash
   ./start-dev.sh
   ```
    - For production:
   ```bash
   ./start-prod.sh
   ```

The containers run as uid 1000, not root, so the `data/` directory has to be writable by it:

```bash
sudo chown -R 1000:1000 data
```

## Troubleshooting

**Bot not responding?**

- Check if the bot is properly configured using `/wallu_status`
- Ensure you've set up the Wallu API key correctly
- Verify that the bot has proper permissions in the group
- Contact for help: [Wallu Support](https://wallubot.com/contact)

## Support

If you encounter any issues:

- Visit [wallubot.com](https://wallubot.com) for general Wallu support
- Check the [Wallu documentation](https://docs.wallubot.com) for API-related questions
- This repository isn't maintained anymore, so issues here won't get fixed. You're welcome to fork it

## License

See the [LICENSE](LICENSE) file for license of this project.
