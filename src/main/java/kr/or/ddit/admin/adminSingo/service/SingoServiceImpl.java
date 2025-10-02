package kr.or.ddit.admin.adminSingo.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import kr.or.ddit.ServiceResult;
import kr.or.ddit.admin.adminSingo.mapper.AdminSingoMapper;
import kr.or.ddit.vo.PaginationInfoVO;
import kr.or.ddit.vo.SingoVO;
import lombok.extern.slf4j.Slf4j;


@Slf4j
@Service
public class SingoServiceImpl implements ISingoService{

	@Autowired
	private AdminSingoMapper adminSingoMapper;

	@Override
	public int selectSttmentCount(PaginationInfoVO<SingoVO> paginationInfoVO) {
		
		return adminSingoMapper.selectSttmentCount(paginationInfoVO);
	}

	@Override
	public List<SingoVO> selectSttmentList(PaginationInfoVO<SingoVO> paginationInfoVO) {
		
		return adminSingoMapper.selectSttmentList(paginationInfoVO);
	}

	@Override
	public List<SingoVO> selecteSingo() {
		
		return adminSingoMapper.selecteSingo();
	}

	@Override
	public List<String> selectPharmacyReasons() {
		
		return adminSingoMapper.selectPharmacyReasons();
	}

	@Override
	public List<String> selectReviewReasons() {

		return adminSingoMapper.selectReviewReasons();
	}


	@Override
	public ServiceResult deleteSingo(SingoVO singoVO) {
		ServiceResult result = ServiceResult.OK;
		Integer[] singoNos = singoVO.getSingoTargetNos();
		if(singoNos != null && singoNos.length > 0) {
			for(int i = 0; i < singoNos.length; i++) {
				int status = adminSingoMapper.deleteSingo(singoNos[i]);
				if(status == 0) {
					result = ServiceResult.FAILED;
					break;
				}
			}
		
	    }
		
		return result;
	}


	@Override
	public int updateConfirm(SingoVO singoVO) {
		 return adminSingoMapper.updateConfirm(singoVO);
	        
    }
}