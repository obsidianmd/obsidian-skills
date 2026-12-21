# Obsidian Agent Skills

> Türkçe çeviri · [İngilizce kaynak](https://github.com/obsidianmd/obsidian-skills/blob/main/README.md)

Obsidian’la kullanabileceğin ajan becerileri.

Bu beceriler [Agent Skills standardını](https://agentskills.io/specification) izler. Claude Code, Claude, ChatGPT, Antigravity, Cursor, GitHub Copilot, Grok Bot, Hermes Agent, Kiro, Muse, OpenClaw, OpenCode ve [beceri destekleyen diğer ajanlarla](https://agentskills.io/clients) çalışır.

## Kurulum

Obsidian; Claude, ChatGPT, Dots, Antigravity, Cursor, Grok Bot, Hermes, Kiro ve OpenClaw için resmî bir eklenti olarak sunulur. Diğer ajanların çoğunda becerileri GitHub’dan kurabilirsin.

### Claude

Resmî Claude eklenti dizininden [Obsidian’ı](https://claude.ai/customize/plugins/id/a38fa062-ebd3-48e0-9a0a-1875a6e94ad5%40anthropic-plugin-directory) ekle.

Claude Code komut satırından:

```sh
claude plugin marketplace add obsidianmd/obsidian-skills
claude plugin install obsidian@obsidian-skills
```

Claude Code oturumu içinden:

```sh
/plugin marketplace add obsidianmd/obsidian-skills
/plugin install obsidian@obsidian-skills
```

Sonradan eklenen becerileri almak için `claude plugin update obsidian@obsidian-skills` komutunu çalıştır.

### ChatGPT

ChatGPT eklenti dizininden [Obsidian’ı](https://chatgpt.com/plugins/plugins_6aee4fde227881919d61b034b1c31096) ekle. Eklenti ChatGPT, Codex ve Dots’ta çalışır.

Bunun yerine bu repodan kurmak için:

```sh
codex plugin marketplace add obsidianmd/obsidian-skills
```

Ardından Codex ya da ChatGPT masaüstü uygulamasındaki eklenti dizininden Obsidian’ı kur.

### Antigravity

Antigravity Marketplace’ten [Obsidian’ı](https://antigravity.google/docs/marketplace/?plugin=obsidian#browse-marketplace-plugins) kur veya şu komutu çalıştır:

```sh
agy plugin install obsidian@antigravity-plugins-partners
```

### Grok Bot

[Grok Bot için Obsidian](https://x.ai/bot/plugin/88871845) sayfasını aç ve **Add to Grok Bot** düğmesini seç.

### Muse

Muse’dan [Obsidian Skills GitHub reposundaki](https://github.com/obsidianmd/obsidian-skills) becerileri kurmasını iste.

Muse, Meta’nın bulutunda çalıştığı için `obsidian-cli` becerisi orada çalışmaz. Muse’da Obsidian Headless kullanırsan oturum açma ve kasa eşitleme işlemleri Meta’nın bulutunda gerçekleşir.

### Cursor

Cursor Marketplace’ten [Obsidian’ı](https://cursor.com/marketplace/obsidian) kur.

### Hermes Agent

Hermes Marketplace’ten [Obsidian’ı](https://hermes-agent.nousresearch.com/marketplace/obsidian) kur veya şu komutu çalıştır:

```sh
hermes plugins install obsidian
```

### Kiro

```sh
kiro-cli powers install obsidian
```

### OpenClaw

ClawHub’daki [Obsidian](https://clawhub.ai/obsidian/plugins/obsidian) eklentisini OpenClaw komut satırından kur:

```sh
openclaw plugins install @obsidian/obsidian
```

### GitHub Copilot, OpenCode ve diğer ajanlar

[npx skills](https://github.com/vercel-labs/skills) ile kur. Araç, hangi ajanlara kurmak istediğini sorar:

```sh
npx skills add https://github.com/obsidianmd/obsidian-skills
```

Elle kurmak istersen `plugins/obsidian/skills/` içindeki klasörleri ajanının beceri klasörüne kopyala. Örneğin GitHub Copilot için bu klasör `~/.copilot/skills/` olur.

## Sürüm yayımlama

Aşağıdaki komut, tüm manifestlerdeki eklenti sürümünü günceller:

```sh
./scripts/bump.sh patch
```

Betik `major`, `minor` ya da `1.1.0` gibi açık bir sürüm numarasını da kabul eder.

Gemini CLI en güncel GitHub sürümünü kurar. Bu yüzden her sürüm için sürüm numarasıyla etiketlenmiş bir GitHub Release yayımla. Ardından `Gemini release archive` iş akışı, beceri dosyalarının kopyalarını içeren `obsidian-gemini.tar.gz` arşivini sürüme ekler. Sürüme başka dosya ekleme: Gemini CLI yalnızca tek dosya varsa onu seçer. Aksi hâlde içinde Gemini manifesti bulunmayan kaynak kod arşivine döner. Arşivi yerelde üretmek için `./scripts/package-gemini.sh` komutunu çalıştır.

Bir GitHub sürümü yayımladığında `ClawHub release` iş akışı, etiketlenmiş eklenti sürümünü ClawHub’da yayımlar. Var olan bir sürümü yayımlamak için iş akışını elle çalıştır ve sürüm etiketini gir.

## Beceriler

| Beceri | Açıklama |
| --- | --- |
| [obsidian-markdown](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills/obsidian-markdown) | Wiki bağlantıları, gömülü içerikler, bilgi kutuları, özellikler ve Obsidian’a özgü diğer söz dizimleriyle [Obsidian Markdown](https://help.obsidian.md/obsidian-flavored-markdown) (`.md`) dosyaları oluştur ve düzenle. |
| [obsidian-bases](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills/obsidian-bases) | Görünümler, filtreler, formüller ve özetlerle [Obsidian Bases](https://help.obsidian.md/bases/syntax) (`.base`) dosyaları oluştur ve düzenle. |
| [json-canvas](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills/json-canvas) | Düğümler, kenarlar, gruplar ve bağlantılar içeren [JSON Canvas](https://jsoncanvas.org/) (`.canvas`) dosyaları oluştur ve düzenle. |
| [obsidian-cli](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills/obsidian-cli) | [Obsidian CLI](https://help.obsidian.md/cli) üzerinden kasalarla çalış, eklenti ve tema geliştir. |
| [obsidian-headless](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills/obsidian-headless) | Masaüstü uygulamasını açmadan [Obsidian Headless](https://help.obsidian.md/headless) ile kasaları komut satırından eşitle ve yayımla. |
| [defuddle](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills/defuddle) | [Defuddle](https://github.com/kepano/defuddle) ile web sayfalarındaki gereksiz içeriği temizleyip Markdown çıkar. Böylece daha az token kullanılır. |
| [knap](https://github.com/obsidianmd/obsidian-skills/tree/main/plugins/obsidian/skills/knap) | JSON ya da CSV verisinden [Knap](https://github.com/obsidianmd/knap) ile Markdown şablonları işle ve toplu dosya üret. |

## Lisans

Bu README, MIT lisanslı İngilizce belgenin Türkçe çevirisidir. Özgün lisans metni:

```text
MIT License

Copyright (c) 2026 Steph Ango (@kepano)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
