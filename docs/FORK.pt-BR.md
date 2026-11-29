# Alerta de Sonolência — fork em português brasileiro

Fork de [toriumib/inemuri_guard](https://github.com/toriumib/inemuri_guard),
mantendo a licença Apache-2.0 e os créditos originais.

## Idioma automático

Usa o primeiro idioma compatível na lista de preferências do aparelho:
português, inglês ou japonês. `pt-BR` e demais variantes de português usam os
textos brasileiros deste fork. Se nenhum idioma for compatível, usa inglês.
Não exige escolha de idioma dentro do aplicativo.

Alterar o idioma do sistema atualiza a interface sem recriar o estado do
monitoramento. Novos alertas usam o idioma atual. Notificações já exibidas ou
agendadas e nomes de canais existentes podem exigir reiniciar o aplicativo.

## Tradução

- Os textos extraídos para os catálogos do upstream: preparação,
  termos resumidos, navegação, monitoramento, sensibilidade, alertas,
  notificações e recursos experimentais de câmera veicular/caminhada.
- Nome do aplicativo, atalho rápido, notificação do serviço e erros da câmera
  no Android.
- Comandos de voz `pare`, `parar`, `acordei`, `estou acordado/acordada` e
  `tô acordado/acordada`. O reconhecedor precisa oferecer português; prefere a
  variante do sistema e depois `pt-BR`. A voz dos avisos de trânsito usa `pt-BR`,
  quando disponível.

Configurações, histórico, hábitos, cochilo, compras, lembretes e avisos nativos
do Android acompanham o idioma selecionado pelo app. Os registros criados por
versões anteriores também são exibidos no idioma atual quando o texto foi
gerado pelo app. Os documentos externos de termos e privacidade abrem em
inglês quando o app está em português. A tradução mantém os números de
emergência e os serviços externos do projeto original.

## APK

Versão: `1.9.3+17`. Tag: `v1.9.3`.
Identificador Android: `io.github.victorcomando.inemuri_guard`.
Pode coexistir com o original, com configurações próprias.

O workflow executa análise estática, testes e compilação antes de publicar o APK
e seu SHA-256. Sem chave privada configurada, usa assinatura de desenvolvimento
gerada no runner: serve para avaliação por instalação direta, não para envio ao
Google Play. Uma compilação futura com outra chave poderá exigir desinstalar a
anterior, apagando os dados locais. Anúncios usam IDs públicos de teste quando
não há configuração privada.

## Verificação

```sh
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
flutter build apk --release
```

Os testes cobrem prioridade dos idiomas, fallback, fluxo inicial em português,
troca de idioma durante a configuração, ação de parar na notificação e idioma
enviado ao SDK de reconhecimento de fala. Não validam câmera, microfone, voz
real nem segundo plano em aparelho físico. Esta versão precisa dessa avaliação
em dispositivo.
