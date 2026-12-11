# Unidades de AdMob de Palabravo

Crear **dos aplicaciones en AdMob**, una Android y otra iOS, y **seis unidades en total**. Usar `com.palabravo.app` como identificador de paquete/bundle de la app correspondiente.

| App | Nombre sugerido de la unidad | Formato | Campo de configuración |
| --- | --- | --- | --- |
| Android | `palabravo_android_banner` | Banner | `androidBannerId` |
| Android | `palabravo_android_pista` | Con recompensa (Rewarded) | `androidRewardedId` |
| Android | `palabravo_android_fin_reto` | Intersticial | `androidInterstitialId` |
| iOS | `palabravo_ios_banner` | Banner | `iosBannerId` |
| iOS | `palabravo_ios_pista` | Con recompensa (Rewarded) | `iosRewardedId` |
| iOS | `palabravo_ios_fin_reto` | Intersticial | `iosInterstitialId` |

Para ambas unidades con recompensa:

- Cantidad de recompensa: **1**.
- Nombre/tipo de recompensa: **pista**.
- Seleccionar **Con recompensa**, no el formato «Intersticial con recompensa».
- La app solicita aceptación explícita y entrega una pista parcial tras recibir el callback de recompensa.

Los intersticiales se utilizan exclusivamente al finalizar retos, con frecuencia, cooldown y límites controlados por la app. Los banners se usan en las pantallas habilitadas por la política de monetización. No crear unidades de apertura.

## Identificadores que se necesitan

1. Los **seis Ad Unit IDs**, con formato `ca-app-pub-…/…`, se guardan en `Palabravo/monetization.json` en los campos indicados.
2. El **App ID Android**, con formato `ca-app-pub-…~…`, sustituye el ID de muestra de `com.google.android.gms.ads.APPLICATION_ID` en `Platforms/Android/AndroidManifest.xml`.
3. El **App ID iOS**, también con `~`, sustituye el ID de muestra de `GADApplicationIdentifier` en `Platforms/iOS/Info.plist`.
4. El Publisher ID `pub-…` se configura como `ADMOB_PUBLISHER_ID` para generar `app-ads.txt` en el sitio.

Los App IDs y Ad Unit IDs cumplen funciones distintas; no intercambiarlos. Las pruebas conservan `testAds: true` y usan las unidades de demostración del SDK. No hace falta crear unidades extra para desarrollo.

Configurar además los mensajes de privacidad de AdMob. Tener unidades creadas no sustituye la configuración de consentimiento, Firebase ni compras.

Referencia: [crear una unidad con recompensa en AdMob](https://support.google.com/admob/answer/7311747?hl=es).

## Android de producción — actualizado el 11 de diciembre de 2026

Usar el registro **Palabravo: Spanish Word Game**, vinculado a `com.palabravo.app` en Google Play y con estado **Ready / Ad serving enabled**.

| Identificador | Valor |
| --- | --- |
| App ID Android | `ca-app-pub-6103700775321270~1988811920` |
| Banner | `ca-app-pub-6103700775321270/8446859748` |
| Intersticial de fin de reto | `ca-app-pub-6103700775321270/7330440381` |
| Recompensado de pistas | `ca-app-pub-6103700775321270/4459513276` |

La unidad recompensada entrega **1 pista**. Las tres unidades pertenecen al mismo registro de Android. Los identificadores quedan incluidos en la app; se necesita publicar un nuevo build para aplicarlos a los dispositivos instalados.

El registro Android anterior, con App ID terminado en `~9349738331`, fue renombrado a **Palabravo Android - anterior (no usar en nuevos builds)** y conserva las unidades antiguas. No usarlo en nuevos builds ni eliminar sus unidades mientras versiones anteriores puedan utilizarlas.

El dispositivo **Zodiara QA - Xiaomi** permanece registrado para pruebas. Esta configuración afecta a las apps de la cuenta que soliciten anuncios desde ese dispositivo, incluido Palabravo; el nombre del dispositivo no limita la prueba a Zodiara. Es normal que muestre «Test Ad» incluso con unidades reales y un build Release.

Antes de publicar iOS, reemplazar también el App ID de muestra de `Info.plist` por el del registro iOS correspondiente.
