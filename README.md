# Revcord

Revcord is a community-maintained desktop customization project based on [Vencord](https://github.com/Vendicated/Vencord).

> Revcord is an independent, unofficial project and is not affiliated with or endorsed by Discord Inc.

## Project scope

- **Windows, macOS and Linux:** desktop builds based on the Vencord codebase.
- **iOS and Android:** separate mobile clients are a future workstream; desktop Vencord cannot be installed directly on mobile.
- **Revcord features:** custom branding, themes, plugin configuration and quality-of-life improvements.

## Development

Revcord currently inherits the Vencord desktop build system. See the upstream [Vencord documentation](https://github.com/Vendicated/Vencord) for prerequisites and development commands.

The package currently requires Node.js 22 or newer and pnpm 12. Use the lockfile in this repository to install the exact dependency versions.

```sh
pnpm install
pnpm build
```

## Upstream

Revcord is a fork of [Vendicated/Vencord](https://github.com/Vendicated/Vencord). Please review upstream changes and retain all applicable license and attribution notices when contributing or redistributing.

## License

This project is distributed under the GNU General Public License v3.0 or later. See [LICENSE](./LICENSE).
