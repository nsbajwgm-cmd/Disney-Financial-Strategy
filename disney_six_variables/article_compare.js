(() => {
  const el = id => document.getElementById(id);
  const labels = {I:'초기 투자액', r:'연 할인율 (%)', cf1:'1년 차 순현금흐름', cf2:'2년 차 순현금흐름', cf3:'3년 차 순현금흐름', q:'창의성 점수'};
  const example = '한 가상 콘텐츠 제작사는 신규 프로젝트의 초기 투자액을 120백만원으로 검토한다. 연 할인율은 8%로 가정했다. 예상 순현금흐름은 1년 차 순현금흐름은 50백만원, 2년 차 순현금흐름은 55백만원, 3년 차 순현금흐름은 60백만원이다. 창의성 평가 점수는 75점으로 가정했다.\n이 기사는 기능 설명을 위한 가상 자료입니다.';
  const patterns = [
    ['I', /초기\s*투자액/],
    ['r', /(?:연\s*)?할인율/],
    ['cf1', /1\s*년\s*차\s*(?:순\s*)?현금\s*흐름/],
    ['cf2', /2\s*년\s*차\s*(?:순\s*)?현금\s*흐름/],
    ['cf3', /3\s*년\s*차\s*(?:순\s*)?현금\s*흐름/],
    ['q', /창의성\s*(?:평가\s*)?점수/]
  ];
  let candidates = [];
  function clear() {
    candidates = [];
    el('article_results').replaceChildren();
    el('article_preview').textContent = '';
    el('article_apply').disabled = true;
  }
  function preview() {
    const next = {...state};
    candidates.filter(c => c.selected && c.valid).forEach(c => next[c.key] = c.value);
    const current = npv(state.I, state.r/100, flows());
    const proposed = npv(next.I, next.r/100, [next.cf1,next.cf2,next.cf3]);
    el('article_preview').textContent = '현재 NPV ' + current.toFixed(2) + ' → 선택 후보 적용 시 ' + proposed.toFixed(2);
    el('article_apply').disabled = !candidates.some(c => c.selected && c.valid);
  }
  function extractArticle() {
    clear();
    const body = el('article_text').value;
    if (!body.trim()) { el('article_status').textContent = '기사 본문을 입력하세요.'; return; }
    for (const [key, labelPattern] of patterns) {
      const suffix = key === 'r' ? '\\s*%' : key === 'q' ? '\\s*점?' : '\\s*(조원|억원|백만원|만원)';
      const re = new RegExp('(?:' + labelPattern.source + ')\\s*(?:은|는|이|가|을|를|:|=)?\\s*([\\d,]+(?:\\.\\d+)?)' + suffix);
      const match = body.match(re);
      if (!match) continue;
      let value = Number(match[1].replaceAll(',', ''));
      if (key !== 'r' && key !== 'q') value *= {'조원':1000000,'억원':100,'백만원':1,'만원':.01}[match[2]];
      const spec = specs.find(s => s[0] === key);
      const valid = Number.isFinite(value) && value >= spec[2] && value <= spec[3] && Math.abs((value-spec[2])/spec[4]-Math.round((value-spec[2])/spec[4])) < 1e-8;
      candidates.push({key,value,valid,selected:valid,source:match[0]});
    }
    const box = el('article_results');
    if (!candidates.length) { el('article_status').textContent = '지원하는 변수와 단위를 찾지 못했습니다.'; return; }
    el('article_status').textContent = candidates.length + '개 후보를 찾았습니다. 적용할 항목을 선택하세요.';
    const table = document.createElement('table');
    const head = document.createElement('tr');
    ['선택','변수','현재 값','기사 후보','원문'].forEach(t => { const th=document.createElement('th'); th.textContent=t; head.append(th); });
    table.append(head);
    candidates.forEach(c => {
      const row=document.createElement('tr'), choice=document.createElement('td'), check=document.createElement('input');
      check.type='checkbox'; check.checked=c.selected; check.disabled=!c.valid; check.setAttribute('aria-label',labels[c.key]+' 선택');
      check.onchange=()=>{c.selected=check.checked;preview()}; choice.append(check); row.append(choice);
      [labels[c.key], String(state[c.key]), String(c.value)+(c.valid?'':' (범위 또는 간격 밖)'), c.source].forEach(t=>{const td=document.createElement('td');td.textContent=t;row.append(td)});
      table.append(row);
    });
    box.append(table); preview();
  }
  el('article_text').oninput = () => { clear(); el('article_status').textContent=''; };
  el('article_file').onchange = async e => {
    const file=e.target.files[0]; if (!file) return;
    if (!/\.(txt|md)$/i.test(file.name)) { el('article_status').textContent='TXT 또는 MD 파일을 선택하세요.'; return; }
    try { el('article_text').value=await file.text(); clear(); el('article_status').textContent='파일을 불러왔습니다. 추출 버튼을 누르세요.'; }
    catch { el('article_status').textContent='파일을 읽을 수 없습니다.'; }
  };
  el('article_example').onclick=()=>{el('article_text').value=example;clear();el('article_status').textContent='가상 기사를 입력했습니다. 추출 버튼을 누르세요.'};
  el('article_extract').onclick=extractArticle;
  el('article_apply').onclick=()=>{
    candidates.filter(c=>c.selected && c.valid).forEach(c=>state[c.key]=c.value);
    controls();draw();clear();el('article_status').textContent='선택한 후보를 모형과 3D 표면에 적용했습니다.';
  };
})();
