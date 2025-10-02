<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="http://www.springframework.org/security/tags" prefix="sec" %>
<!DOCTYPE html>
<html>

	 <!-- head태그 -->
	<%@include file="/WEB-INF/views/adminModule/head.jsp" %>
<style>
.section_table tbody tr.clicked-row {
    background-color: #FFFFFF !important; /* 흰색 배경 */
}
</style>
<body>

    <span class="wrap">
                                 		<!-- menu(header) -->
        <%@include file="/WEB-INF/views/adminModule/header.jsp" %>
        <!-- section -->
        <span class="section_wrap">
            <span class="section_title_wrap">
                <span class="section_title">신고관리</span>
                <span class="section_btn_wrap">
                    <button type="button" class="del_btn">삭제하기</button>
                </span>
            </span>
               <form id="searchForm" method="get" action="/admin/singoList"> 
			    <input type="hidden" name="page" id="page" value="1" />
			    <input type="hidden" name="searchType" id="searchType" value="all" />
			    <input type="hidden" name="searchWord" id="searchWord" />
			    <input type="hidden" name="category" id="category" value="${selectedCategory}" />
			    <sec:csrfInput/>
			</form>
            

            <!-- filter -->
            <span class="section_filter_wrap">
                <span class="section_filter_top">
                    <span class="main_tab_wrap">
					<c:set var="singoTotalCount" value="0"/>
					<!-- 신고 분류당(리뷰, 약국) 신고개수 총 수 합산 -->
					<c:forEach items="${singoList}" var="singo">
					    <c:set var="singoTotalCount" value="${singoTotalCount + singo.singoCnt}"/>
					</c:forEach>
					
					<!-- 전체 탭 -->
					<span class="main_tab ${selectedsttemtTy eq '0' ? 'main_tab_on' : ''}" data-sttemnt-ty="0">
					    <span class="tab_name">전체</span>
					    <span class="tab_num"><span>${singoTotalCount}</span></span>
					</span>
					
					<!-- 신고 분류 목록 탭 -->
					<c:forEach items="${singoList}" var="singo">
					    <span class="main_tab ${selectedsttemtTy eq singo.sttemntTy ? 'main_tab_on' : ''}" 
					          data-sttemnt-ty="${singo.sttemntTy}">
					        <span class="tab_name">${singo.sttemntTy}</span>
					        <span class="tab_num"><span>${singo.singoCnt}</span></span>
					    </span>
					</c:forEach>

                    </span>
                    <span class="section_search_wrap">
                        <span class="search_select_wrap" style="width: 60px;">
                            <span class="search_select">전체</span>
                            <span class="search_option_wrap">
                                <span class="search_option" data-type="all">전체</span>
                                <span class="search_option ${searchType eq 'name' ? 'selected' :'' }" data-type="person">신고자</span>
                                <span class="search_option ${searchType eq 'name' ? 'selected' : ''}" data-type="name">신고대상</span>
                                <span class="search_option${searchType eq 'name' ? 'selected' : ''}" data-type="content">신고내용</span>
                            </span>
                        </span>
                        <span class="search_input"><input type="text" placeholder="검색어를 입력해주세요" id="searchKeyword"></span>
                        <button type="button" class="search_btn"><img src="${pageContext.request.contextPath}/resources/admin/img/icon/search.svg" alt="검색"></button>
                    </span>
                </span>
             </span>
			<span class="section_filter_bottom">
				<c:choose>
					<c:when test="${selectedsttemtTy eq '약국'}">
						<span class="sub_tab_wrap sub_tab_wrap2">
							<span class="sub_tab">전체</span>
							<c:forEach items="${reasons}" var="reason">
								<span class="sub_tab">${reason}</span>
							</c:forEach>
						</span>
					</c:when>
					<c:when test="${selectedsttemtTy eq '리뷰'}">
						<span class="sub_tab_wrap sub_tab_wrap3">
							<span class="sub_tab">전체</span>
							<c:forEach items="${reasons}" var="reason">
								<span class="sub_tab">${reason}</span>
							</c:forEach>
						</span>
					</c:when>
					<c:otherwise>
						<span class="sub_tab_wrap" style="display:none;"></span>
					</c:otherwise>
				</c:choose>
			</span>
            <span class="section_table_wrap">
                <!-- content -->
                <table class="section_table" cellspacing="0" cellpadding="0">
                    <thead>
                        <tr>
                            <td class="td_check td_check_all"><input type="checkbox"></td>
                            <td class="td_num">No.</td>
                            <td class="td_type">분류</td>
                            <td class="td_id">신고자</td>
                            <td class="td_id">신고대상</td>
                            <td class="td_type">타입</td>
                            <td class="td_name">신고내용</td>
                            <td class="td_date">신고일</td>
                            <td class="td_view">확인여부</td>
                        </tr>
                    </thead>
                    
                    
                    <tbody id="singoTableBody">
                    	<c:set value="${paginationInfoVO.dataList }" var="singoList"/>
                    	<c:forEach var="singo" items="${singoList }">
                        <tr>
                            <td class="td_check"><input type="checkbox" class="singoChk" value="${singo.sttemntBbsNo}"></td>
                            <td class="td_num">${singo.sttemntBbsNo }</td>
                            <td class="td_type">${singo.sttemntTy }</td>
                            <td class="td_id">${singo.userNo }</td>
                            <td class="td_id">${singo.sttemntTrgetNo }</td>
                            <td class="td_type">${singo.sttemntResn }</td>
                            <td class="td_name td_whitespace">${singo.sttemntCn }</td>
                            <td class="td_date">${singo.sttemntDe }</td>
                            <td class="td_view"><input type="checkbox" name="confirmStatus" value="${singo.sttemntBbsNo}"  <c:if test="${singo.cnfirmYn == 1}">
                    		checked="checked"
                			</c:if>
            				/></td>
                        </tr>
                       </c:forEach>
                    </tbody>
                </table>
            </span>
            <style>
            </style>

            <!-- pagingnation -->
            <span class="section_page_wrap">
                <span class="section_page_inner" id="pagingArea">
                    ${paginationInfoVO.pagingHTML }
                </span>
            </span>
         </span>
    </span>

</body>
<script type="text/javascript">
$(document).on("change", "input[name='confirmStatus']", function() {
    const isChecked = $(this).prop("checked");
    const sttemntBbsNo = $(this).val();        // 신고 게시글 번호

    // 전송할 데이터 객체 생성
    // 체크박스 상태에 따라 cnfirmYn 값을 1 (확인) 또는 0 (미확인)으로 설정
    const data = {
    	sttemntBbsNo: sttemntBbsNo,
        cnfirmYn: isChecked ? 1 : 0
    };


    // AJAX 요청
    $.ajax({
        url: "/admin/update", // 불필요한 '+' 기호 제거
        type: "POST",
        contentType: "application/json;charset=utf-8",
        data: JSON.stringify(data),
        headers : {"${_csrf.headerName}" : "${_csrf.token}"},
        success: function(res) {
        	if (res === "OK") {
            	if(isChecked){
            	    alert("확인 처리가 완료되었습니다.");	
                } else {
                    alert("확인 처리가 취소되었습니다.");
                }
            } else { // 서버 응답이 "OK"가 아닐 경우
            	alert("확인 처리에 실패했습니다.");
            }
        },
        error: function(xhr, status, error) {
            console.log("status:", xhr.status);
            console.log("response:", xhr.responseText);
            console.log("headers:", xhr.getAllResponseHeaders());
            alert("서버 오류: " + xhr.status + " / " + error);
        }

    });
});
$(function(){
	// 분류 카테고리 영역
	let mainTab = $(".main_tab");		// 분류 카테고리 Element 
	let delbtn = $(".del_btn");			// 삭제 버튼
	

	
	//로딩시 전체 데이터 조회
	let pagingArea = $("#pagingArea");
	let searchForm = $("#searchForm");
	
	// 페이지 로드 시, 현재 선택된 탭에 따라 하위 탭을 보여주는 함수
	function initializeSubTabs() {
		// 현재 활성화된 메인 탭의 'data-sttemnt-ty' 값을 가져옴
		const selectedType = $(".main_tab.main_tab_on").data("sttemntTy");
		
		// 모든 하위 탭을 숨김
		$(".sub_tab_wrap").hide();
		
		// 'selectedType' 값에 따라 해당하는 하위 탭을 표시
		if (selectedType === '약국') {
			$(".sub_tab_wrap2").show();
		} else if (selectedType === '리뷰') {
			$(".sub_tab_wrap3").show();
		}
	}
	
	// 페이지 로드 시 함수 호출
	initializeSubTabs();
	
	
	mainTab.on("click", function(){
	    let sttemntTy = $(this).data("sttemntTy"); 
	    
	    // '전체' 탭을 누르면 모든 검색 조건을 제거하고 기본 URL로 이동합니다.
	    if (sttemntTy === '0') {
	        location.href = "/admin/singoList";
	    } 
	    // 그 외 탭을 누르면 선택된 분류 값만 URL에 포함하여 이동합니다.
	    else {
	        location.href = "/admin/singoList?sttemntTy=" + sttemntTy;
	    }
	});
	
	delbtn.on("click", function(){
		let singoNoArray = []; 
		let singoChk = $(".singoChk:checked");
		singoChk.map(function(i,v){
		    singoNoArray.push(v.value);
		});
		
		let data = {
			singoTargetNos : singoNoArray
		}
		
		$.ajax({
			url : "/admin/delete",
			type : "post",
			contentType: "application/json;charset=utf-8",
			data : JSON.stringify(data),
			headers : {"${_csrf.headerName}" : "${_csrf.token}"},
			success : function(res){
				// OK : 성공, FAILED : 실패
				if(res === "OK"){
					location.href = location.href;
				}else{
					alert("서버에러, 잘못된 요청입니다!");
				}
			},
			error : function(error, status, thrown){
				console.log(error);
				console.log(status);
				console.log(thrown);
			}
		});
	});
	
    pagingArea.on("click", "span", function(event){
		event.preventDefault();
		let pageNo = $(this).data("page");
		if(pageNo){
			$("#page").val(pageNo);
		}
		//검색 조건 유지
		$("#searchType").val("${searchType}");
		$("#searchWord").val("${searchWord}");
		
		
		searchForm.submit();
	});
    
  //서브 탭 클릭 이벤트
  $(".sub_tab").click(function() {
  // 1. 모든 하위 탭의 활성 클래스 제거
  $(".sub_tab").removeClass("sub_tab_on");
  // 2. 클릭한 탭에 활성 클래스 추가
  $(this).addClass("sub_tab_on");
  
  // 3. 클릭한 하위 탭의 텍스트(신고 사유)를 가져옵니다.
  const selectedReason = $(this).text();
  
  // 4. 현재 활성화된 메인 탭의 분류(약국 또는 리뷰)를 가져옵니다.
  const currentMainTabType = $(".main_tab.main_tab_on").data("sttemntTy");
  
  // 5. 가져온 값들을 조합하여 새로운 URL을 만듭니다.
  // URLSearchParams는 URL 파라미터를 쉽게 다룰 수 있는 객체입니다.
  const urlParams = new URLSearchParams(window.location.search);
  
  // 현재 URL의 sttemntTy 파라미터를 유지합니다.
  urlParams.set('sttemntTy', currentMainTabType);
  
  // sttemntResn 파라미터에 클릭한 사유를 추가합니다.
  urlParams.set('sttemntResn', selectedReason);
  
  // 새로운 URL로 페이지를 이동시킵니다.
  window.location.href = "/admin/singoList?" + urlParams.toString();
});

    // 옵션 목록 열기/닫기
    $(".search_select").click(function() {
        $(".search_option_wrap").slideToggle();
    });

    // 옵션 클릭 시 텍스트 반영 + 목록 닫기
    $(".search_option").click(function() {
    	 let searchType = $(this).data("type");
    	    let selectedText = $(this).text();

   	$("#searchType").val(searchType);
   	$(".search_select").text(selectedText);//선택된 테스트로 변경
   	$(".search_option_wrap").slideUp(); //옵션 목록 닫기
 	 });
    
 	// 검색 버튼 클릭 시 폼 전송
    $(".search_btn").click(function(){
        // 입력된 검색어를 hidden 필드에 설정
		let searchWord = $("#searchKeyword").val();
		 $("#searchWord").val(searchWord);

        
        // 검색 폼 전송
        $("#searchForm").submit();
    });

       
    // 전체 체크박스 클릭 시 하위 체크박스 모두 체크/해제
    $(document).on("change", ".td_check_all input[type='checkbox']", function() {
        var isChecked = $(this).is(":checked");
        $(".td_check input[type='checkbox']").prop("checked", isChecked);
    });

    // 개별 체크박스 상태 변경 시 전체 체크박스 상태 반영
    $(document).on("change", ".td_check input[type='checkbox']", function() {
        var total = $(".td_check input[type='checkbox']").length;
        var checked = $(".td_check input[type='checkbox']:checked").length;
        $(".td_check_all input[type='checkbox']").prop("checked", total === checked);
    });
    // ⭐ 추가된 코드 시작: 테이블 행 클릭 시 흰색 배경 적용
    $("#singoTableBody").on("click", "tr", function() {
        // 1. 모든 행에서 'clicked-row' 클래스 제거 (이전에 클릭된 행의 색깔 제거)
        $("#singoTableBody tr").removeClass("clicked-row");

        // 2. 현재 클릭된 행에 'clicked-row' 클래스 추가 (흰색 배경 적용)
        $(this).addClass("clicked-row");
    });
    // ⭐ 추가된 코드 끝
    
});

</script>

</html>