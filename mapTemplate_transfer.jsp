<%-- Created by IntelliJ IDEA. User: eltov Date: 2024-03-15 Time: 오후 1:33 To change this template use File | Settings |
  File Templates. --%>
  <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <style>
      /* 폰트 */
      @font-face {
        font-family: 'NotoSansCJK';
        src: url(/include/font/NotoSansCJKkr-Bold.woff2) format('woff2');
        font-weight: 700;
      }

      @font-face {
        font-family: 'NotoSansCJK';
        src: url(/include/font/NotoSansCJKkr-Medium.woff2) format('woff2');
        font-weight: 500;
      }

      @font-face {
        font-family: 'NotoSansCJK';
        src: url(/include/font/NotoSansCJKkr-Regular.woff2) format('woff2');
        font-weight: 400;
      }

      @font-face {
        font-family: 'NotoSansCJK';
        src: url(/include/font/NotoSansCJKkr-Light.woff2) format('woff2');
        font-weight: 300;
      }

      @font-face {
        font-family: 'NotoSansCJK';
        src: url(/include/font/NotoSansCJKkr-Light.woff2) format('woff2');
        font-weight: 200;
      }

      @font-face {
        font-family: 'NotoSansCJK';
        src: url(../../include/font/NotoSansCJKkr-Thin.woff2) format('woff2');
        font-weight: 100;
      }

      @font-face {
        font-family: 'NanumSquareNeo';
        src: url(../../include/font/NanumSquareNeoTTF-aLt.woff2) format('woff2');
        font-weight: 300;
      }

      @font-face {
        font-family: 'NanumSquareNeo';
        src: url(../../include/font/NanumSquareNeoTTF-bRg.woff2) format('woff2');
        font-weight: 400;
      }

      @font-face {
        font-family: 'NanumSquareNeo';
        src: url(../../include/font/NanumSquareNeoTTF-cBd.woff2) format('woff2');
        font-weight: 700;
      }

      @font-face {
        font-family: 'NanumSquareNeo';
        src: url(../../include/font/NanumSquareNeoTTF-dEb.woff2) format('woff2');
        font-weight: 800;
      }

      @font-face {
        font-family: 'NanumSquareNeo';
        src: url(../../include/font/NanumSquareNeoTTF-eHv.woff2) format('woff2');
        font-weight: 900;
      }

      #pop_map_view {
        position: relative;
        width: 100%;
        height: 100%;
      }

      .fids-transfer #pop_map_view {
        position: static;
        width: 100%;
        height: 100%;
      }

      .map-dim {
        position: absolute;
        width: 100%;
        height: 100%;
        background-color: rgba(0, 0, 0, .7);
      }

      .pop_map_layer {
        position: absolute;
        width: 3007px;
        height: 1480px;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
      }

      .btn_close {
        position: absolute;
        left: 100%;
        top: 0;
        background-color: #242647;
        width: 102px;
        height: 102px;
        padding: 27px 29px;
        box-shadow: 9px 6px 38px -7px #000;

      }

      #pop_map .hidden {
        display: none;
      }

      #pop_map .vhidden {
        visibility: hidden;
      }

      #new_map_wrap {
        position: relative;
        width: 100%;
        height: 100%;
        background: rgb(34, 44, 54);
      }

      #pop_map section {
        width: 100%;
        height: 100%;
      }

      #pop_map .map_wrap {
        position: relative;
        width: 100%;
        height: 1480px;
      }

      #pop_map .floor_title_area {
        position: absolute;
        top: 100px;
        left: 100px;
      }

      #pop_map .floor_title_area h2 {
        font-size: 15rem;
        line-height: 1;
        padding-bottom: 20px;
      }

      #pop_map .title span {
        font-size: 60px;
      }

      #pop_map .aside_box #currentBtn {
        width: 100%;
        height: 108px;
        border-radius: 40px;
      }
    </style>
    <div id="new_map_wrap" class="map_ko_KR">
      <section>
        <div class="map_wrap">
          <div class="floor_title_area">
          </div>
          <div id="map" style="width: 100%; height: 100%;">
            <iframe id="map-frame" sandbox="allow-scripts allow-same-origin allow-forms allow-modals"
              src="http://10.4.208.71:10280/kiosk/floor.html?kiosk_code=${computerUsid}"
              style="width: 100%; height: 100%;"></iframe>
          </div>
        </div>
      </section>

      <footer class="base_ui">

    </div>
    <div class="place_list">

    </div>
    </footer>

    <aside>
      <div class="aside_box">

      </div>
    </aside>
    </div>
    <script type="text/javascript">
      const frameMapLoader = {
        iframe: document.getElementById("map-frame").contentWindow,
        selector: {
          baseUI: $("#pop_map .base_ui"),
          storeHide: $("#pop_map .store_title"),
          storeShow: $("#pop_map .store_show"),
          store: $("#pop_map .store_list"),
          facility: $("#pop_map .facility li"),
          location: $("#pop_map .location"),
          place: $("#pop_map .place_list"),
          area: $("#pop_map .area_list"),
          floor: $("#pop_map .floor_list"),
          bigCate: $("#pop_map .big_cate_list"),
          midCate: $("#pop_map .mid_cate_list"),
        },
        baseUIData: [],
        cateList: [],
        storeList: [],
        noStoreMidCate: ["0000U", "0000H", "0000Z", "0000V"],
        lang: {
          type: ["ko_KR", "en_US", "ja_JP", "zh_CN"],
          num: 0,
          storeNms: ["nameKr", "nameEn", "nameJp", "nameCn"],
        },
        current: {
          place: "P03",
          area: "",
          floor: "",
          baseUIDataIndex: 0,
          baseUIFloorId: "",
          floorCate: [],
          bigCateIndex: -1,
          midCate: [],
        },
        init: function () {
          let deviceInfo = apg.intro.data.deviceInfo;

          this.baseUIData = [];
          this.cateList = [];
          this.storeList = [];

          this.current.place = deviceInfo.terminalId;
          this.current.area = deviceInfo.location;
          this.current.floor = deviceInfo.floor;
          this.current.baseUIDataIndex = 0;
          this.current.baseUIFloorId = "";
          this.current.floorCate = [];
          this.current.bigCateIndex = -1;
          this.current.midCate = [];

          this.event();
          this.langCheck();
          this.dataLoad();

          if ($("#introLoadingPopup").length > 0) {
            $("#introLoadingPopup").css("display", "none");
            $("#introLoadingPopup").hide();
          }
        },
        openReady: function () {
          $("#pop_map .store_show").addClass("hidden");
          $("#pop_map .store_box").removeClass("vhidden");

          this.langCheck();
        },
        reSetUI: function () {
          console.info("### reSetUI ###");

          let deviceInfo = apg.intro.data.deviceInfo;
          let current = this.current;

          current.place = deviceInfo.terminalId;
          current.area = deviceInfo.location;
          current.floor = deviceInfo.floor;
          current.baseUIDataIndex = 0;
          current.baseUIFloorId = "";
          current.floorCate = [];
          current.bigCateIndex = -1;
          current.midCate = [];

          $("#pop_map .store_list").closest(".store_wrap").css('display', 'none');
          this.uiRender("place");
        },
        langCheck: function () {
          console.info(this.lang.num)
          console.info(this.lang.type.indexOf("nowLang"))
          debugger;
          if (this.lang.num === this.lang.type.indexOf("nowLang")) {
            // TODO : 원본
            return;
          }

          let frm = this.iframe;
          // MAP 언어설정
          frm.postMessage(
            {
              sect: "LANG",
              type: nowLang, // TODO : 원본
            },
            "*"
          );

          this.lang.num = this.lang.type.indexOf(nowLang);

          let langKind = "ko";
          try {
            langKind = nowLang.split("_")[0];
          } catch (e) { }
          let eleType = "";
          let langData = "";

          $("#pop_map .btn-list.lang-change button").each(function () {
            eleType = $(this).closest(".btn-list").attr("data-type");
            langData = $(this).attr("data-lang-" + langKind);
            if (langData) {
              if (["facility", "storeShow"].indexOf(eleType) > -1) {
                $(this).find("span").html(langData);
              } else {
                $(this).html($(this).attr("data-lang-" + langKind));
              }
            }
          });
          let storeMidCateTitle = $("#pop_map .store_title h3");
          storeMidCateTitle.text(storeMidCateTitle.data("lang-" + langKind));
        },
        dataLoad: function () {
          let _this = this;

          let deviceTerminalId = apg.intro.data.deviceInfo.terminalId;
          let storeUrl = "";
          // let storeTmIds = ['P01', 'P02'];
          // let baseUINm = 'T1';
          let storeTmIds = [];
          let baseUINm = "";
          if (deviceTerminalId === "P03") {
            storeTmIds = ["P03"];
            baseUINm = "T2";
          }

          // ** 기본 UI 데이터 로드 ( 장소, 구역, 층 )
          $.getJSON("${tsctx}/resources/data/tsMapBaseUIData.json", function (res) {
            console.info("### Base UI 데이터 로드 success ###");
            _this.baseUIData = res[baseUINm];
          })
            .fail(function (err) {
              console.error(err.responseText);
            })
            .complete(function () {
              console.info("### Base UI 데이터 로드 complete ###");
              console.info(_this.baseUIData);

              // ** 카테고리 데이터 로드
              $.getJSON(
                "${tsctx}/resources/data/tsMapCategory.json",
                function (res) {
                  console.info("### 카테고리 데이터 로드 success ###");
                  _this.cateList = res;
                }
              )
                .fail(function (err) {
                  console.error(
                    "### 카테고리 데이터 로드 error ### : " + err.status
                  );
                })
                .complete(function () {
                  console.info("### 카테고리 데이터 로드 complete ###");
                  console.info(_this.cateList);

                  // ** 상점 데이터 로드
                  for (let id of storeTmIds) {
                    storeUrl = "/apg/ws/facility/getFacilities2?terminalId=" + id;

                    $.getJSON(storeUrl, function (res) {
                      console.info("### " + id + " 상점 데이터 로드 success ###");

                      if (_this.storeList.length > 0) {
                        _this.storeList.push(...res);
                      } else {
                        _this.storeList = res;
                      }
                    })
                      .fail(function (err) {
                        console.error(
                          "### " +
                          id +
                          " 상점 데이터 로드 error ### : " +
                          err.status
                        );
                      })
                      .complete(function () {
                        console.info(
                          "### " + id + " 상점 데이터 로드 complete ###"
                        );
                        console.info(_this.storeList);
                        _this.uiRender("place");
                      });
                  }
                });
            });
        },
        uiRender: function (k, v) {
          let deviceInfo = apg.intro.data.deviceInfo;

          let current = this.current;
          let selector = this.selector;
          let lang = this.lang;
          let storeList = this.storeList;
          let langNum = lang.num;
          let html, row, btnList;

          if (k !== "area") {
            btnList = selector[k].find("ul.btn-list");
            btnList.empty();
          }

          // ** 건물(장소) 랜더링 ( 최초 1번 동작 )
          if (k === "place") {
            for (let i = 0; i < this.baseUIData.length; i++) {
              row = this.baseUIData[i];
              if (row.area !== "T") {
                html = "<li>";
                html += "   <button>제 2여객 터미널</button>";
                html += "</li>";

                btnList.append(html);
                btnList.find("li:last button").attr({
                  "data-index": i,
                  "data-id": row.place + row.area,
                  "data-place": row.place,
                  "data-area": row.area,
                  "data-lang-ko": row.title[0],
                  "data-lang-en": row.title[1],
                  "data-lang-ja": row.title[2],
                  "data-lang-zh": row.title[3],
                });
              }
            }

            // * 현재 디스플레이 장소 및 구역 자동 선택
            var nowPlaceId = current.place + current.area;
            if (current.place !== "P02" || current.area !== "T") {
              nowPlaceId = current.place;
            }

            selector.place
              .find("button[data-id=" + nowPlaceId + "]")
              .trigger(tscommonUi.getDefaultTriggerEvent());
          }
          // ** 구역(일반/면세) 랜더링
          else if (k === "area") {
            //* 구역(일반/면세) 션택 숨김
            //* 교통센터(T) 및 탑승동(F)가 고정되어 구역선택 불필요
            if (current.area) {
              selector.area.find(".btn-list").addClass("hidden");
              this.uiRender("floor");
              return;
            }

            //* 구역(일반/면세) 션택 활성
            //* 현재 디스플레이 구역 자동 선택
            selector.area.find(".btn-list").removeClass("hidden");
            selector.area
              .find("button[data-area=" + deviceInfo.location + "]")
              .trigger(tscommonUi.getDefaultTriggerEvent());
          }
          // ** 층 랜더링
          else if (k === "floor") {
            var floorsData =
              this.baseUIData[current.baseUIDataIndex].floors[current.area];
            let deviceId = deviceInfo.terminalId + deviceInfo.floor
            var deviceFloorId = deviceId + deviceInfo.location;
            var selectedFloorId = "";

            for (let i = 0; i < floorsData.length; i++) {
              row = floorsData[i];

              if (i === 0 || row.id === deviceFloorId) {
                selectedFloorId = row.id;
              }

              html = "<li>";
              html += "   <button>" + row.title + "</button>";
              html += "</li>";

              btnList.append(html);
              btnList.find("li:last button").attr({
                "data-id": row.id,
                "data-floor": row.floor,
              });
            }

            selector.floor
              .find("button[data-id=" + selectedFloorId + "]")
              .trigger(tscommonUi.getDefaultTriggerEvent());
          }
          // ** 빅카테고리 랜더링
          else if (k === "bigCate") {
            for (let i = 0; i < current.floorCate.length; i++) {
              row = current.floorCate[i];

              html = "<li>";
              html += "   <button>" + row.localedValues[langNum] + "</button>";
              html += "</li>";

              btnList.append(html);
              btnList.find("li:last button").attr({
                "data-index": i,
                "data-id": row.bigCategory,
                "data-lang-ko": row.localedValues[0],
                "data-lang-en": row.localedValues[1],
                "data-lang-ja": row.localedValues[2],
                "data-lang-zh": row.localedValues[3],
              });
            }
            if (selector.bigCate.find("button").length > 0) {
              // selector.bigCate
              //   .find("button:eq(0)")
              //   .trigger(tscommonUi.getDefaultTriggerEvent());
            } else {
              current.bigCateIndex = -1;

              selector.midCate.find("ul.btn-list").empty();
              selector.store.find("ul.btn-list").empty();
              selector.store.closest(".store_wrap").css('display', 'none');
            }
          }
          // ** 미들카테고리 랜더링
          else if (k === "midCate") {
            var midCateList =
              current.floorCate[current.bigCateIndex].midCategoryies;
            var storeCnt = 0;
            var midCateDiff = [];
            var jrow;

            console.info(current.bigCateIndex, midCateList);

            for (let i = 0; i < midCateList.length; i++) {
              row = midCateList[i];

              storeCnt = 0;
              for (let j = 0; j < storeList.length; j++) {
                jrow = storeList[j];
                midCateDiff = row.category.filter((x) =>
                  jrow.midCategories.includes(x)
                );
                if (
                  current.place === jrow.terminalId &&
                  current.floor === jrow.floor &&
                  current.area === jrow.locationId &&
                  midCateDiff.length > 0 &&
                  jrow.mapId
                ) {
                  storeCnt++;
                }
              }
              if (storeCnt > 0) {
                html = "<li>";
                html += "   <button>" + row.localedValues[langNum] + "</button>";
                html += "</li>";

                btnList.append(html);
                btnList.find("li:last button").attr({
                  "data-index": i,
                  "data-id": row.category,
                  "data-lang-ko": row.localedValues[0],
                  "data-lang-en": row.localedValues[1],
                  "data-lang-ja": row.localedValues[2],
                  "data-lang-zh": row.localedValues[3],
                });
              }
            }

            if (selector.midCate.find("button").length > 0) {
              selector.midCate
                .find("button:eq(0)")
                .trigger(tscommonUi.getDefaultTriggerEvent());
            } else {
              current.midCate = [];

              selector.store.find("ul.btn-list").empty();
              selector.store.closest(".store_wrap").css('display', 'none');
            }
          }
          // ** 상점리스트 랜더링
          else if (k === "store") {
            var storeTitle = "";
            // 상점목록 제외 (화장실, 심장제세동기, 유아휴계실, 흡연실)
            var noStoreMidCate = this.noStoreMidCate;
            var storeMidCateDiff = [];
            var nameKr, nameEn, nameCn, nameJp;

            for (let i = 0; i < storeList.length; i++) {
              row = storeList[i];
              storeMidCateDiff = row.midCategories.filter((x) =>
                current.midCate.includes(x)
              );
              if (
                current.place === row.terminalId &&
                current.floor === row.floor &&
                current.area === row.locationId &&
                storeMidCateDiff.length > 0 &&
                row.mapId &&
                noStoreMidCate.indexOf(row.repMidCategoryCode) === -1
              ) {
                storeTitle = row[lang.storeNms[langNum]];
                nameKr = row.nameKr;
                nameEn = row.nameEn;
                nameCn = row.nameCn;
                nameJp = row.nameJp;
                if (row.description && row.nameKr !== row.description) {
                  storeTitle += row.description;
                  nameKr += row.description;
                  nameEn += row.description;
                  nameCn += row.description;
                  nameJp += row.description;
                }
                html = "<li>";
                html += "   <button>" + storeTitle + "</button>";
                html += "</li>";

                btnList.append(html);
                btnList.find("li:last button").attr({
                  "data-id": row.actualFacilityId,
                  "data-lang-ko": nameKr,
                  "data-lang-en": nameEn,
                  "data-lang-ja": nameJp,
                  "data-lang-zh": nameCn,
                });
              }
            }
          }
        },
        event: function () {
          let _this = this;
          let selector = this.selector;
          let frm = this.iframe;
          let current = this.current;
          let deviceInfo = apg.intro.data.deviceInfo;

          // ### 하단(메인) UI 클릭 이벤트 ###
          selector.baseUI.on(tscommonUi.defaultEventType, "button", function () {
            $(this).closest("ul").find("li").removeClass("active");
            $(this).closest("li").addClass("active");

            var type = $(this).closest("ul").data("type");
            var frmSendData = null;
            var nextUIRender = null;

            // *** Place(장소) ( 교통센터, T1~2, 탑승동 )
            if (type === "place") {
              current.place = $(this).data("place");
              current.area = $(this).data("area");
              current.baseUIDataIndex = 1; // $(this).data('index');

              nextUIRender = "area";

              // frmSendData = {
              //   sect: "TERMINAL",
              //   type: current.place,
              // };
            }
            // *** Area(구역) 클릭 ( 일반, 면세 )
            else if (type === "area") {
              current.area = $(this).data("area");

              nextUIRender = "floor";

              frmSendData = {
                sect: "AREA",
                type: current.area,
              };
            }
            // *** Floor(층) ( B1,1F,2F,3F,4F,5F )
            else if (type === "floor") {
              current.floor = $(this).data("floor");
              current.baseUIFloorId = $(this).data("id");


              current.floorCate = [];
              for (let i = 0; i < _this.cateList.length; i++) {
                row = _this.cateList[i];
                if (row.floor.indexOf(current.baseUIFloorId) > -1) {
                  current.floorCate = row.list;
                  break;
                }
              }

              nextUIRender = "bigCate";

              selector.midCate.addClass("hidden");
              if ($('#pop_map .store_wrap').css('display') === 'block') {
                $('#pop_map .store_wrap').css('display', 'none');
              }
              frmSendData = {
                sect: "FLOOR",
                type: current.floor,
              };
            }
            // Big category ( 음식, 쇼핑, 편의시설, 공공시설 ... )
            else if (type === "bigCate") {
              current.bigCateIndex = $(this).data("index");
              current.bigCate = $(this).data('id').toString().split(',');


              nextUIRender = "midCate";

              selector.midCate.removeClass("hidden");

              frmSendData = {
                sect: 'BIGCATEGORY',
                terminalId: current.place,
                locationId: current.area,
                floor: current.floor,
                bigCategory: current.bigCate
              };

            }
            // *** Middle category ( 한식, 양식, 아시안푸드 ... )
            else if (type === "midCate") {
              let noStoreMidCateCheck = false;
              let noStoreDifference = [];
              current.midCate = [];
              try {
                current.midCate = $(this).data("id").toString().split(",");
                noStoreDifference = _this.noStoreMidCate.filter((x) =>
                  current.midCate.includes(x)
                );

                if (noStoreDifference.length > 0) {
                  noStoreMidCateCheck = true;
                }
              } catch (e) {
                console.error(e);
              }

              if (noStoreMidCateCheck) {
                selector.store.closest(".store_wrap").css('display', 'none');

                selector.facility
                  .find("button[data-id=" + current.midCate + "]")
                  .trigger(tscommonUi.getDefaultTriggerEvent());
                return;
              } else {
                $("#pop_map .store_title h3")
                  .attr({
                    // XXX : 레이아웃 변경으로 인해 코드 수정
                    "data-lang-ko": $(this).data("lang-ko"),
                    "data-lang-en": $(this).data("lang-en"),
                    "data-lang-ja": $(this).data("lang-ja"),
                    "data-lang-zh": $(this).data("lang-zh"),
                  })
                  .text($(this).text());
                selector.store.closest(".store_wrap").css('display', 'block');
              }

              nextUIRender = "store";

              // frmSendData = {
              //                   sect: 'MIDCATEGORY',
              //                   terminalId: current.place,
              //                   locationId: current.area,
              //                   floor: current.floor,
              //                   bigCategory: current.bigCate,
              //                   midCategory: current.midCate
              //               };
            }

            // *** UI 랜더링
            if (nextUIRender) {
              _this.uiRender(nextUIRender);
            }
            // *** 프레임에 메세지 전달
            if (frmSendData) {
              frm.postMessage(frmSendData, "*");
            }
          });

          // ### 시설(상점) 목록 클릭 이벤트 ###
          selector.store.on(tscommonUi.defaultEventType, "button", function () {
            var storeId = $(this).data("id");

            frm.postMessage(
              {
                sect: "STOREPOPUP",
                type: "STORE",
                id: storeId,
              },
              "*"
            );
          });

          // ### 시설(상점) 목록 숨김 이벤트 ###
          selector.storeHide.on(tscommonUi.defaultEventType, function () {
            $(this).closest(".store_box").addClass("vhidden");
            selector.storeShow.removeClass("hidden");
          });
          // ### 시설(상점) 목록 보기 이벤트 ###
          selector.storeShow.on(tscommonUi.defaultEventType, "button", function () {
            $(this).closest(".store_show").addClass("hidden");
            selector.storeHide.closest(".store_box").removeClass("vhidden");
          });

          // ### 편의시설(사이드) UI 클릭 이벤트 ( AED, 유아휴게실, 흡연실, 화장실 ) ###
          selector.facility.on(tscommonUi.defaultEventType, "button", function () {
            var type = $(this).data("type");
            frm.postMessage(
              {
                sect: "FACILITY",
                type: type,
                floor: current.floor,
              },
              "*"
            );
          });

          // ### 현재위치(사이드) 클릭 이벤트 ###
          selector.location.on(tscommonUi.defaultEventType, "button", function () {
            var type = $(this).data("type");

            _this.reSetUI();

            frm.postMessage(
              {
                sect: "MYLOCATION",
              },
              "*"
            );
          });

        },
      };
    </script>