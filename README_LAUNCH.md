# mousebert.org 런칭 — GitHub Pages (무료)

비용: 0원 (GitHub Pages는 public 저장소 무료). 낸 돈은 Namecheap 도메인 1년치뿐.
폴더: `~/Downloads/MouseBERT/static_site/`
  index.html · data/ (JSON) · CNAME(mousebert.org) · .nojekyll · publish.sh · update.sh

---------------------------------------------------------------
## 1. GitHub에 올리기 — Mac 터미널에서 (최초 1회)

    brew install gh            # 이미 있으면 생략 (gh --version 으로 확인)
    cd ~/Downloads/MouseBERT/static_site
    bash publish.sh

- 처음이면 브라우저가 열리면서 GitHub 로그인 → 승인 (화면에 나오는 8자리 코드 입력)
- 끝나면 https://kdh4win4.github.io/mousebert-site/ 에서 확인 (1~2분)
  (데이터 경로가 상대경로라 임시 주소에서도 전부 정상 동작)

---------------------------------------------------------------
## 2. Namecheap DNS 연결

Namecheap → Domain List → mousebert.org → **Manage** → **Advanced DNS** 탭
기존 레코드(URL Redirect, parking CNAME 등)는 휴지통으로 지우고, 아래 5개 추가:

| Type  | Host | Value                 |
|-------|------|-----------------------|
| A     | @    | 185.199.108.153       |
| A     | @    | 185.199.109.153       |
| A     | @    | 185.199.110.153       |
| A     | @    | 185.199.111.153       |
| CNAME | www  | kdh4win4.github.io.   |

(TTL은 Automatic 그대로)  ※ Nameservers 는 "Namecheap BasicDNS" 그대로 두기

---------------------------------------------------------------
## 3. HTTPS 켜기 (DNS 반영 후, 보통 10분~몇 시간)

GitHub → kdh4win4/mousebert-site → **Settings → Pages**
- Custom domain 에 `mousebert.org` 가 들어가 있고 "DNS check successful" 확인
- **Enforce HTTPS** 체크 (인증서 발급 중이면 회색 — 잠시 후 다시)

확인:  https://mousebert.org

DNS 반영 확인 (터미널):

    dig +short mousebert.org        # 185.199.x.x 4줄이 나오면 OK

---------------------------------------------------------------
## 4. 나중에 수정해서 다시 올리기

    cd ~/Downloads/MouseBERT/static_site
    bash update.sh

데이터(KB)를 갱신했다면 먼저:

    cd ~/Downloads/MouseBERT/backend
    python3 static_build.py 1
    python3 static_build.py 2 0 999
    python3 static_build.py 3
    cp ../frontend/index.html ../static_site/index.html   # ← 프런트 바꿨을 때만. 이 경우 STATIC MODE 블록이
                                                          #    사라지므로 Claude에게 재주입 요청
    cd ../static_site && bash update.sh

---------------------------------------------------------------
## 정적판 범위
- Axes / Molecules / Validation / Methods: 실데이터 전체 (분자 카드 144개)
- Assay Designer: sirolimus·metformin·MPTP·rotenone·haloperidol·donepezil 미리 계산
- Model Finder: Mtor·Snca·App·Lrrk2·Sod1·Gba1 미리 계산
- Triangulate 실시간 문헌 검색: demo 모드
나중에 VPS 라이브로 가면 index.html 의 STATIC MODE <script> 블록만 지우면 됩니다.
