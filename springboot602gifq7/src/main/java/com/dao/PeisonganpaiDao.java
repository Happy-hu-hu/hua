package com.dao;

import com.entity.PeisonganpaiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.PeisonganpaiVO;
import com.entity.view.PeisonganpaiView;


/**
 * 配送安排
 * 
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
public interface PeisonganpaiDao extends BaseMapper<PeisonganpaiEntity> {
	
	List<PeisonganpaiVO> selectListVO(@Param("ew") Wrapper<PeisonganpaiEntity> wrapper);
	
	PeisonganpaiVO selectVO(@Param("ew") Wrapper<PeisonganpaiEntity> wrapper);
	
	List<PeisonganpaiView> selectListView(@Param("ew") Wrapper<PeisonganpaiEntity> wrapper);

	List<PeisonganpaiView> selectListView(Pagination page,@Param("ew") Wrapper<PeisonganpaiEntity> wrapper);

	
	PeisonganpaiView selectView(@Param("ew") Wrapper<PeisonganpaiEntity> wrapper);
	

}
