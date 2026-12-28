# 창의성과 자본 선순환 연구실

## 실행

index.html을 브라우저에서 열면 3D 표면과 2D 단면이 함께 표시됩니다. 슬라이더를 조정하고 3D 그래프를 드래그하세요. 기사 본문과 출처를 입력한 뒤 변수 후보 찾기를 누릅니다. 후보의 원문 문맥과 단위를 확인하고 가정에 적용을 선택하세요.

지원하는 기사 변수는 초기 투자액, 할인율, 창의성 평가 점수입니다. 원화의 조원·억원·백만원·만원과 달러의 million USD·billion USD·백만 달러를 인식합니다. 선택한 통화와 다른 금액은 적용하지 않습니다. 환율 환산은 수행하지 않습니다. 기사 URL은 출처 기록용이며 자동으로 본문을 가져오지 않습니다. 입력 자료는 브라우저 메모리에서 처리되며 저장 버튼으로 CSV를 내려받을 수 있습니다.

MATLAB에서는 현재 폴더를 이 폴더로 설정한 뒤 strategy_dashboard를 실행하세요. 3D 표면과 3개의 2D 그래프가 한 창에 표시됩니다. uifigure와 uiaxes를 사용하므로 이를 지원하는 MATLAB 버전이 필요합니다. MATLAB 실행 검증은 별도로 필요합니다.

## 그래프 수식

I는 초기 투자액, q는 0~100의 창의성 점수, r은 소수로 표현한 연 할인율, beta는 가정한 민감도입니다. a1=0.28, a2=0.30, a3=0.25입니다.

CF_t = I(a_t + beta q)

NPV = -I + sum[t=1..3] CF_t / (1+r)^t

3D 표면은 x축 q, y축 I, z축 NPV입니다. r과 beta는 슬라이더로 고정하거나 변경합니다.

2D 창의성 단면은 I와 r을 고정하고 q를 변경합니다. 2D 투자액 단면은 q와 r을 고정하고 I를 변경합니다. 할인율 민감도는 I와 q를 고정하고 r을 변경합니다. 현금흐름 막대는 CF_1, CF_2, CF_3입니다.

NPV/I = -1 + sum[t=1..3] (a_t + beta q)/(1+r)^t

손익분기 창의성 점수는 beta > 0일 때 q* = [1 - sum a_t/(1+r)^t] / [beta sum 1/(1+r)^t]입니다. q*가 0~100 범위 밖이면 해당 범위 안에서 손익분기점이 없을 수 있습니다.

모든 계수는 가상의 연구 가정입니다. 기사에 나온 매출이나 영업이익을 현금흐름으로 간주하지 않습니다. 기준금리와 프로젝트 할인율은 서로 다릅니다. 창의성 점수와 현금흐름의 관계는 실증 추정된 결과가 아닙니다.

## MATLAB 그래프 공유

MathWorks의 Display Interactive Graphics on Webpages 문서에 따르면 지원 버전에서 exportgraphics로 HTML 인터랙티브 웹 캔버스를 내보낼 수 있습니다. HTML 형식은 R2026a부터 지원됩니다. 예를 들어 일반 figure의 축을 exportgraphics(ax, 'figure.html')로 내보낸 뒤 브라우저에서 확인합니다. UI 슬라이더와 MATLAB 콜백은 이 그래프 내보내기만으로 실행되지 않습니다.

MATLAB 실행 로직 전체를 브라우저에서 사용하려면 App Designer 앱으로 구성하고 MATLAB Compiler의 Web App 기능으로 패키징하여 MATLAB Web App Server에 배포하는 경로를 검토하세요. MathWorks는 Web App Server를 신뢰된 인트라넷 환경용으로 안내합니다. 라이선스와 서버 조건을 확인하세요.

이 폴더의 index.html은 같은 수식을 JavaScript로 구현한 독립 웹 앱입니다. MATLAB 런타임 없이 사용할 수 있습니다.

## GitHub Pages 게시

공개 가능한 index.html만 별도의 저장소 또는 게시 전용 폴더에 넣고 Settings > Pages > Build and deployment > Deploy from a branch에서 브랜치와 폴더를 선택합니다. 배포가 끝나면 Pages 화면에 사이트 주소가 표시됩니다.

GitHub Pages는 일반적으로 비공개 저장소에서 게시하더라도 사이트가 공개될 수 있습니다. 요금제와 조직 설정에 따라 비공개 저장소 지원 여부도 다릅니다. 논문과 원문 부록을 공개할 권한을 확인하고, 공개할 HTML만 별도로 게시하세요. 이 패키지는 실제 외부 게시를 수행하지 않았습니다.

## 공식 문서

- https://www.mathworks.com/help/matlab/creating_plots/display-interactive-graphics-in-web-pages.html
- https://www.mathworks.com/help/matlab/ref/exportgraphics.html
- https://www.mathworks.com/help/compiler/web-apps.html
- https://docs.github.com/en/pages/getting-started-with-github-pages/creating-a-github-pages-site
