package com.dao;

import com.entity.XianhualeixingEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.XianhualeixingVO;
import com.entity.view.XianhualeixingView;


/**
 * 鲜花类型
 * 
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
public interface XianhualeixingDao extends BaseMapper<XianhualeixingEntity> {
	
	List<XianhualeixingVO> selectListVO(@Param("ew") Wrapper<XianhualeixingEntity> wrapper);
	
	XianhualeixingVO selectVO(@Param("ew") Wrapper<XianhualeixingEntity> wrapper);
	
	List<XianhualeixingView> selectListView(@Param("ew") Wrapper<XianhualeixingEntity> wrapper);

	List<XianhualeixingView> selectListView(Pagination page,@Param("ew") Wrapper<XianhualeixingEntity> wrapper);

	
	XianhualeixingView selectView(@Param("ew") Wrapper<XianhualeixingEntity> wrapper);
	

}
