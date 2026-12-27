# FloraScan — Identificador de Plantas

Aplicativo simples e coeso para identificar plantas pela câmera do celular (folhas, flores e frutos), mapear os ambientes da sua casa e consultar informações na internet.

## Download do APK (Android)

- **[Baixar FloraScan.apk diretamente (290 KB)](https://github.com/daianepeixoto/flora-scan/raw/main/FloraScan.apk)**
- Página do arquivo: [FloraScan.apk no GitHub](https://github.com/daianepeixoto/flora-scan/blob/main/FloraScan.apk)

Compatível com Android 7.0 a 15.

> Por ser um APK assinado com chave de debug local, o Android pedirá permissão para instalar aplicativos de fontes desconhecidas na primeira vez.

## Recursos

- **Câmera ao vivo & Galeria:** identifica pela foto de folha, flor ou fruto (com seletor de foco).
- **Análise visual local (offline):** analisa cor predominante, textura e densidade de riscos/nervuras (filtro Sobel) com base em 24 espécies brasileiras (Pitaya, Limoeiro, Roseira, Costela-de-Adão, Espada-de-São-Jorge e mais).
- **Busca na Internet & IA opcional:** na aba **Internet**, conecte uma chave gratuita do **Google Gemini Vision** ou **Pl@ntNet** (salva apenas localmente no aparelho) para identificar qualquer espécie do mundo pela foto.
- **Meu Mapa:** organize onde cada planta fica (Quintal, Varanda, Sala, Cozinha, Jardim ou local personalizado) com backup em `.json`.
- **Guia de Folhas & Flores:** pesquise e compare características como espessura, nervuras e cuidados.

## Estrutura

- `index.html`, `manifest.json`, `sw.js`, `assets/`: versão Web/PWA.
- `android/`: projeto Android nativo leve (Java + WebView servindo `https://florascan.local/` para suporte nativo a `getUserMedia` + `CameraFileProvider` para câmera/galeria nativa + `WindowInsets` Android 15).

## Recompilar o APK

Com Java 11+ e Android SDK (build-tools 35.0.0 e platform android-35):

```bash
bash android/build_apk.sh
```
