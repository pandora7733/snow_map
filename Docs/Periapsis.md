# Periapsis · 블랙홀 프리팹과 관측 씬

## 다른 씬에 블랙홀 배치하기

1. Project 창에서 [BlackHole.prefab](../Assets/Periapsis/BlackHole.prefab)을 원하는 씬의 Hierarchy로 드래그한다. 별도의 카메라, UI, 스카이박스가 추가되지 않는다.
2. 최상위 `BlackHole`의 Position으로 중심을 옮기고 Rotation으로 원반을 기울인다. 로컬 Y축이 원반의 회전축이다. Scale의 세 축을 같은 비율로 조절하면 구형이 유지된다. 자식 오브젝트의 상대 크기는 유지한다.
3. 처음에는 카메라 앞 약 16~25유닛에 기본 크기로 배치한다. 기본 크기에서 사건의 지평선 반지름은 0.4유닛, 원반 바깥 반지름은 11.6유닛이다. 선택 테두리는 광선을 계산하는 반지름 12유닛의 전체 영역이다.
4. Inspector의 **Black Hole Object**에서 `Exposure`, `Glow`, `Disc Detail`, `Rotation Speed`를 조정한다. 속도 0은 원반을 멈추고 음수는 역재생한다. `Time Offset`으로 같은 씬의 여러 원반에 서로 다른 시작 시각을 줄 수 있다.

[PeriapsisWorld.unity](../Assets/Scenes/PeriapsisWorld.unity)는 설산과 은하수를 배경으로 프리팹 하나를 배치한 예제다. Scene 뷰에서 주위를 돌거나 Main Camera를 옮기면 원반의 앞뒤와 관측 각도가 달라진다. 이 씬의 산과 하늘은 예제 씬에만 들어 있다.

카메라를 고정해도 은하수와 별이 천천히 흐르며 블랙홀 주위에서 휘어 보인다. [MilkyWaySky.mat](../Assets/Periapsis/MilkyWaySky.mat)의 `Sky Drift (pixels/sec)`로 원본 파노라마의 이동 속도를 조절한다. 기본값은 초당 10픽셀이다. 0이면 하늘이 멈추고 음수면 반대 방향으로 흐른다. 카메라와 블랙홀의 회전, 강착원반의 재생 속도에는 영향을 주지 않는다.

### 렌더링 범위

`Event Horizon`은 깊이를 쓰는 검은 구체다. [BlackHoleObject.shader](../Assets/Periapsis/BlackHoleObject.shader)는 `Light Field` 구체를 통과하는 광선을 로컬 좌표로 계산해 강착원반, 광자 고리와 그림자를 그린다. 원반은 광선과의 교점으로 표현한다. 프리팹은 중력이나 충돌을 물리 오브젝트에 적용하지 않는다.

배경 왜곡에는 URP 카메라의 **Opaque Texture**를 사용한다. **Depth Texture**는 앞쪽 물체가 배경에 섞이는 현상을 줄인다. 이 프로젝트의 PC 설정에는 둘 다 켜져 있다. 카메라 설정에서 Opaque Texture를 끄면 배경은 그대로 보이고 블랙홀과 원반은 계속 표시된다. `Background Distortion`을 0으로 설정해도 같은 효과를 얻는다.

배경 렌즈는 화면에 보이는 불투명 물체와 하늘을 이용한 근사다. 화면 밖, 물체에 가려진 배경, 투명 파티클 및 다른 블랙홀의 원반은 왜곡에 포함되지 않는다. 물체가 겹치는 경계에서는 왜곡이 끊겨 보일 수 있다.

## 전체 화면 비행 시뮬레이션

[Periapsis.unity](../Assets/Scenes/Periapsis.unity)를 열고 Game 뷰에서 Play를 누른다. 편집 중에는 12초 장면이 보인다. 재생하면 0초부터 60초 경로를 반복한다. 다른 씬의 URP 설정과 빌드 씬 목록은 그대로 유지한다.

### 관측 방법

| 조작 | 동작 |
| --- | --- |
| 마우스 왼쪽 드래그, 방향키 | 자유 관측으로 전환해 시점을 돌린다. |
| 휠, +, − | 중심까지의 거리를 7~105 Rs 범위에서 바꾼다. |
| Space | 재생하거나 일시 정지한다. 정지한 상태에서도 시점을 바꿀 수 있다. |
| A, 자동 비행 버튼 | 자유 관측에 들어갔던 비행 시각의 경로로 복귀한다. |
| 하단 시간 막대 | 원반과 비행 시간을 함께 옮기고 자동 비행으로 전환한다. |
| R | 0초부터 다시 재생한다. |
| H, Esc | H로 조작부를 숨기거나 다시 표시한다. Esc로 설정을 닫고 조작부를 표시한다. |
| F | 에디터에서는 Game 뷰를 최대화하거나 복원한다. PC 플레이어에서는 전체 화면을 전환한다. |
| P, PNG 저장 버튼 | 현재 렌더링 해상도로 은하수 출처를 포함한 PNG를 저장한다. 조작부는 제외한다. |

PNG는 `Application.persistentDataPath/Periapsis` 폴더에 저장한다. Unity Console에 실제 경로가 출력된다. 해상도 설정은 가로세로 비율을 유지하는 상한이다. 4K로 저장하려면 Game 뷰의 해상도를 3840×2160으로 설정하고 관측 설정에서 4K를 선택한다. 자동 설정은 재생 중 프레임 시간에 맞춰 해상도를 조절하고 일시 정지하면 최대 4K로 다시 그린다.

- 12초에 **중력 렌즈**를 전환하면 은하수와 원반의 휘어짐을 비교할 수 있다.
- 32초에 **도플러 효과**를 전환하면 원반 양쪽의 밝기 차이를 확인할 수 있다.
- 48초에는 원반과 거의 나란히 선다. 일시 정지하고 위아래로 드래그하면 앞쪽 원반이 그림자를 가리는 모습이 바뀐다.

### 구현과 조정

`Main Camera`의 [Periapsis Player](../Assets/Periapsis/PeriapsisPlayer.cs)에서 편집용 미리보기 시간과 효과를 바꿀 수 있다. 원반의 미세한 결은 `Disc Detail`로 조절한다. 기본값 5는 첨부 미리보기에 맞춘 값이다. 낮추면 움직이는 가는 선의 깜빡임이 줄어든다.

[Flight.cs](../Assets/Periapsis/Flight.cs)는 원본 14개 키프레임과 자유 관측을 처리한다. [PhotonPaths.cs](../Assets/Periapsis/PhotonPaths.cs)는 회전하지 않는 블랙홀의 광선 경로와 광행 시간을 4차 Runge–Kutta 방법으로 미리 계산한다. Rs는 슈바르츠실트 반지름이다. [BlackHole.hlsl](../Assets/Periapsis/BlackHole.hlsl)은 각 광선과 얇은 원반의 교점을 최대 세 번 계산하고 중력 적색편이와 도플러 효과를 적용한다. 원반의 난류, 발광과 광자 고리의 밝기는 시각적 근사다.

[Periapsis.shader](../Assets/Periapsis/Periapsis.shader)와 [PeriapsisRenderer.cs](../Assets/Periapsis/PeriapsisRenderer.cs)가 HDR 렌더링, 빛 번짐과 색 변환을 처리한다. 전용 카메라 앞의 사각형이 최종 화면을 표시한다. 가상 관측자의 위치는 셰이더로 전달되며, 중력 렌즈는 이 씬의 은하수와 강착원반에 적용된다. PC에서 Shader Model 4.5, RGFloat 텍스처와 ARGBHalf 렌더 타깃을 사용한다.

## 출처

- 사용자가 제공한 `Periapsis-source.zip`의 JavaScript와 GLSL을 Unity C#과 URP HLSL로 이식했다.
- 은하수는 [The Milky Way panorama](https://www.eso.org/public/images/eso0932a/) © ESO/S. Brunier, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)이다. 제공된 `sky.js`의 JPEG를 사용하고 렌더링할 때 구면 투영, 중력 렌즈 왜곡, 색 보정과 빛 번짐을 적용한다.
- 원작자가 참고한 [Alessandro Roussel의 영상](https://www.youtube.com/watch?v=OxwHLsjgzdk)과 [Eric Bruneton의 논문](https://arxiv.org/abs/2010.08735)은 원본 README에 기재돼 있다.
