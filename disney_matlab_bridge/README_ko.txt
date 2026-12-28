interactive_model.html은 다운로드 원본의 바이트를 그대로 복사했습니다.
기존 웹 모형과 MATLAB 그래프는 별도 화면입니다. MATLAB 내보내기에는 웹 모형의 슬라이더 콜백이 포함되지 않습니다.

1. MATLAB R2026a 이상에서 export_disney_surface.m을 열고 실행합니다.
2. 생성된 disney_matlab_surface.html을 이 폴더에 넣습니다. MATLAB Online이라면 다운로드합니다.
3. index.html을 브라우저에서 열고 MATLAB 3D 그래프 버튼을 누릅니다.
4. 로컬 파일 표시가 제한되면 이 폴더에서 터미널에 python -m http.server 8000 을 입력하고 http://localhost:8000/ 을 엽니다.
5. 그래프 회전에는 MathWorks 웹 캔버스 리소스를 불러올 인터넷 연결이 필요할 수 있습니다.

스크립트는 원본 웹 모형의 3D 수식을 사용합니다. 기본값은 I=100, q=60, r=0.10입니다.
MATLAB 스크립트의 값을 바꾸면 다시 실행하고 HTML을 교체하세요. 웹 슬라이더 변경은 내보낸 MATLAB 그래프에 자동 반영되지 않습니다.
실제 MATLAB 렌더링과 브라우저 회전은 MATLAB 및 브라우저에서 확인해야 합니다.
