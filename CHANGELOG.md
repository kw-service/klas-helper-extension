# Changelog

## 2.3.0.0 (2026.12.07)

- [Added] 현장실습, 교환학생, 군학점 등 KLAS 시간표에 없는 학기와 과목을 시간표에 표시하도록 추가했습니다. (https://github.com/kw-service/klas-helper-extension/pull/48)
- [Added] 이미지 크기를 본문 너비에 맞추고 원본 크기로 전환할 수 있는 기능을 추가했습니다. (https://github.com/kw-service/klas-helper-extension/pull/44)
- [Updated] 계절학기 강의실의 시간표 문구를 같은 교시와 장소끼리 묶어 표시하도록 개선했습니다. (https://github.com/kw-service/klas-helper-extension/pull/49)
- [Updated] 수강 과목 현황의 과제 칼럼에 퀴즈를 포함하고 동적 링크를 적용했습니다. (https://github.com/kw-service/klas-helper-extension/pull/45)
- [Updated] 홈 화면의 온라인 강의에서 ZOOM 또는 녹화 영상이 없는 항목을 제외하도록 변경했습니다. (https://github.com/kw-service/klas-helper-extension/pull/43)
- [Fixed] 뒤로가기 후 로딩 오버레이가 사라지지 않는 문제를 수정했습니다. (https://github.com/kw-service/klas-helper-extension/pull/46)

## 2.2.1.0 (2026.02.26)

- [Fixed] Firefox 지원을 추가하였습니다. (https://github.com/kw-service/klas-helper-extension/pull/40)
- [Removed] 공지사항 기능을 삭제했습니다.

## 2.2.0.0 (2025.06.12)

- [Added] 온라인 강의 인증시 번호를 자동으로 Trim 하도록 변경하였습니다. (https://github.com/kw-service/klas-helper-extension/pull/36)
- [Added] 온라인 강의 진행시 볼륨 조절을 수동으로 하고, 최대 8배까지 조절할 수 있는 기능을 추가하였습니다. (https://github.com/kw-service/klas-helper-extension/pull/37)

## 2.1.2.0 (2025.05.10)

- [Added] 졸업생 성적조회기능 대응 기능을 추가했습니다. (https://github.com/kw-service/klas-helper-extension/pull/32)
- [Added] 공지사항 기능을 추가했습니다.

## 2.1.1.1 (2023.11.13)

- [Fixed] 소프트웨어융합대학 홈페이지 링크를 수정하였습니다.

## 2.1.1.0 (2023.11.09)

- [Fixed] 단축키 안내가 표시되지 않던 버그를 수정했습니다.
- [Fixed] 배속 초과 조절이 불가능하던 버그를 수정했습니다. (https://github.com/kw-service/klas-helper-extension/issues/23)

## 2.1.0.0 (2023.09.20)

- [Fixed] 수강인원 조회 기능이 동작하지 않던 오류를 해결했습니다. (https://github.com/klas-helper/klas-helper-extension/issues/16)
- [Fixed] 빠졌던 기능인 검색어 없이 강의를 검색할 수 있는 기능을 추가했습니다.
- [Added] 졸업가부 및 졸업불가사유 확인 메뉴를 추가했습니다.
- [Added] 강의 계획서 개선 및 에브리타임 강의평 정보 연동 기능이 추가되었습니다. (https://github.com/klas-helper/klas-helper-extension/pull/24)

## 2.0.3.0 (2023.06.25)

- [Fixed] KLAS 구조 변경으로 인해 작동하지 않던 일부 기능(강의계획서 수강인원 조회 등)을 수정하였습니다.
- [Added] 강의계획서 새 창 조회 기능을 추가하였습니다.
- [Added] 강의계획서 내 수강인원 조회 기능을 추가하였습니다.

## 2.0.2.5 (2023.05.02)

- [Updated] 인증 우회 로직과 영상 다운로드 기능을 제거하였습니다. (https://github.com/klas-helper/klas-helper-extension/issues/16)

## 2.0.2.4 (2023.05.02)

- [Updated] 인증 우회 로직을 수동으로 적용할 수 있게 하였습니다.

## 2.0.2.3 (2023.05.01)

- [Fixed] 사이트 구조 변경으로 인해 작동하지 않던 비디오 다운로드 기능을 복구하고, 무력화 로직을 개선하였습니다.

## 2.0.2.2 (2023.04.27)

- [Fixed] 사이트 구조 변경으로 인해 작동하지 않던 2분 쿨타임 제거와 비디오 다운로드 기능을 복구하였습니다.

## 2.0.2.1 (2023.04.21)

- [Fixed] 사이트 구조 변경으로 인해 작동하지 않던 2분 쿨타임 제거, 세션 자동갱신 기능, 스마트 인증 제거 기능을 복구하였습니다.

## 2.0.2.0 (2023.03.21)

- [Added] 다크 모드에서 [수강 과목 현황]의 텍스트 하이라이팅 기능이 추가되었습니다.

## 2.0.1.1 (2023.03.03)

- [Fixed] KLAS 사이트의 CSP 제한으로 인해 일부 기능이 작동하지 않던 문제를 수정하였습니다 (Chart.js, jquery.modal.js)

## 2.0.1.0 (2023.01.10)

- [Added] 세션 자동 갱신 기능을 추가하였습니다.

## 2.0.0.0 (2022.09.21)

- [Updated] Manifest 버전을 3으로 업데이트하였습니다.
- [Updated] Firefox 지원을 일시 중단하였습니다.
- [Updated] Klas Helper 팝업 창(index.html)에서 버전을 확인할 수 있도록 변경하였습니다.
- [Added] "강의계획서 조회" 기능이 추가되었습니다.
- [Added] 로그인 시 Capslock 확인 기능이 추가되었습니다.

## 1.2.0.1 (2022.09.13)

- [Fixed] 강의 영상의 초기 속도가 0으로 설정되던 문제를 수정하였습니다.

## 1.2.0.0 (2022.09.12)

- [Fixed] 작은 뷰에서 스크롤이 발생하여 속도 조절 등을 할 수 없었던 문제를 해결하였습니다.
- [Updated] 강의 영상 재생 시 최대, 최소 속도 제한을 제거하고 0.1 단위로 속도 조절이 가능하게 수정하였습니다.

## 1.1.0.0 (2022.05.28)

- [Added] 상단바의 "강의종합정보"에 광운대학교 홈페이지와 각 단과별, 학과별 홈페이지 링크를 추가하였습니다.

## 1.0.9.0 (2022.05.22)

- [Added] 슬라이드가 존재하는 강의에 "슬라이드 받기" 버튼이 추가되었습니다.

## 1.0.8.1 (2022.05.12)

- [Fixed] "강의 묻고답하기" 글의 개수가 정상적으로 출력되지 않던 오류를 수정하였습니다.

## 1.0.8.0 (2022.05.09)

- [Added] "강의 종합" 화면에 "강의 묻고답하기" 항목을 추가하였습니다.

## 1.0.7.2 (2021.12.13)

- [Fixed] 메인 화면의 시간표 시간이 정상적으로 표시되지 않던 오류를 수정하였습니다.

## 1.0.7.1 (2021.12.09)

- [Fixed] 비디오 다운로드 버튼이 표시되지 않던 오류를 수정하였습니다.
- [Fixed] 시간표 고정 기능이 불안정하게 작동하던 오류를 수정하였습니다.

## 1.0.7 (2021.12.05)

- [Fixed] 시간표 변경 시 시간이 정상적으로 표시되지 않는 오류를 수정하였습니다.
- [Added] "시간표 고정" 기능이 추가되었습니다.

## 1.0.6 (2021.11.16)

- [Fixed] Klas Helper가 작동하지 않던 오류를 수정하였습니다.
- [Added] 베타 모드가 추가되었습니다. 베타 모드를 활성화하면 릴리즈 버전이 아닌 원격 저장소의 베타 버전 소스코드를 사용합니다.
- [Added] 기존 Tempermonkey 스크립트를 감지하는 코드를 추가하였습니다.

## 1.0.5 (2021.11.11)

- [Updated] Klas에 favicon이 적용되도록 변경하였습니다.
- [Added] 다크 모드가 추가되었습니다.
