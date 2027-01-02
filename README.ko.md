# Almighty 3D MCP 서버 & REST API (한국어 가이드)

Claude Code, Cursor, Windsurf, ChatGPT 및 자체 AI 에이전트에서 3D 캐릭터(VRM 0.x/1.0, VRChat PC+Quest, MMD PMX, Unity/Godot FBX/GLB), Live2D 파츠 분리 PSD, 3D 프린팅 STL 모델을 생성하고 변환하는 공식 Remote MCP 서버 및 REST API입니다.

## 원클릭 연결 (OAuth 2.1 Remote MCP)

```bash
# Claude Code (OAuth 2.1 원클릭 연결)
claude mcp add --transport http almighty-3d https://almighty.you/api/mcp/connect

# 키 없이 Look-First 캐릭터 주문 및 무료 조회
claude mcp add --transport http almighty-3d-free https://almighty.you/api/mcp
```

## 한국어 창작자 · 개발자 핵심 페이지 (먼저 3D/움직임 확인 후 결제)

- **그림 1장으로 VRM 0.x/1.0 버튜버 아바타 생성 (6,900원 · 4종 세트 19,900원)**: https://almighty.you/ko/image-to-vrm
- **그림 1장으로 Live2D 파츠 분리 PSD 생성 (20개 투명 레이어)**: https://almighty.you/ko/image-to-live2d
- **무료 CC0 Live2D 연습용 PSD 6종 (가입 불필요)**: https://almighty.you/ko/free-live2d-psd
- **그림 1장으로 VRChat PC+Quest 아바타 생성**: https://almighty.you/ko/image-to-vrchat-avatar
- **그림 1장으로 MMD PMX 모델 생성**: https://almighty.you/ko/image-to-mmd-model
- **개발자 REST API 문서 / OpenAPI 3.1 / MCP 메타데이터**: https://almighty.you/docs/api | https://almighty.you/openapi.json | https://almighty.you/.well-known/mcp.json
- **MIT 오픈소스 VRM/VRChat/PMX & Live2D PSD 바이너리 검증 CLI**: https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/live2d-vrm-vtuber-2027/ko/


## 2D->3D 전후 비교 실측・일회성 크레딧 팩・REST API / HTTP 402 (2027년 1월)

![2D 일러스트에서 65본 리깅 3D 캐릭터 변환 전후](https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/assets/almighty-before-after-2d-to-rigged-3d.png)

- 전후 비교 및 REST API / HTTP 402 / MCP 가이드 (MIT Node.js / Python 예제): https://founden-bot.github.io/image-to-vrm-vrchat-mmd-guide/api-workflows-2027/
- 3D 캐릭터 4종 세트 (19,900원, 첫 번째 캐릭터 3D 확인 후 결제): https://almighty.you/ko/image-to-vrm?set=4
- Studio & API 12개월 일회성 팩 (10모델 19,900원 / 35모델 $50, 카카오페이·네이버페이 지원): https://almighty.you/pricing#packs


## 2027 최신 에이전트 디스커버리 및 오프라인 3D 뷰어

- **MCP 및 에이전트 문서 허브:** https://founden-bot.github.io/almighty-3d-mcp/
- **Global A2A Registry:** https://www.a2a-registry.org/agent/you.almighty.almighty_3d
- **무료 iPhone / iPad / Mac 3D 뷰어 앱 (오프라인 VRM/PMX/GLB/FBX/STL):** https://apps.apple.com/app/id6851774203
- **2027 버튜버 / VRChat / MMD 제작 비용 비교:** [버튜버 비용](https://almighty.you/ko/vtuber-model-cost) | [VRChat 비용](https://almighty.you/ko/vrchat-avatar-commission-price) | [MMD 비용](https://almighty.you/ko/mmd-model-commission-price)
