# snow_map

눈 덮인 산과 협곡이 있는 4km × 5km 크기의 Unity 게임 맵입니다. 아직 만드는 중입니다.

![위에서 본 맵](Docs/map.png)

| 협곡 | 큰 산 |
|---|---|
| ![협곡](Docs/canyon.png) | ![큰 산](Docs/mountain.png) |

## 필요한 프로그램

- Unity **6000.3.29f1** (Unity Hub에서 설치)
- [Git](https://git-scm.com/downloads)과 [Git LFS](https://git-lfs.com)

## 내려받기

지형 파일은 Git LFS로 저장되어 있습니다. **Download ZIP으로 받으면 지형이 빠질 수 있으니** 아래 명령으로 받아 주세요.

```
git lfs install
git clone https://github.com/pandora7733/snow_map.git
```

## 맵 보기

1. Unity Hub에서 **Add > Add project from disk**를 누르고 내려받은 `snow_map` 폴더를 고릅니다. 처음 열 때는 몇 분 걸립니다.
2. `Assets/SnowMap/Scenes/SnowMap` 씬을 엽니다.
3. **Play**를 누릅니다.

| 조작 | 키 |
|---|---|
| 이동 / 달리기 / 점프 | WASD / Shift / Space |
| 시점 / 카메라 거리 | 마우스 / 휠 |
| 날기 켜고 끄기 | F (위로 E, 아래로 Q) |
| 주요 장소로 이동 | 숫자 1~9 |

## 캐릭터 모델 안내

개발 중에 쓰는 캐릭터 모델은 재배포가 금지되어 있어 이 저장소에 없습니다. 그래서 씬에 모델이 없다는 표시가 나오고 캐릭터가 보이지 않지만, 이동하며 맵을 둘러보는 데는 문제가 없습니다.
