package com.dao;

import com.entity.XianhuashangpinEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.XianhuashangpinVO;
import com.entity.view.XianhuashangpinView;


/**
 * 鲜花商品
 * 
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
public interface XianhuashangpinDao extends BaseMapper<XianhuashangpinEntity> {
	
	List<XianhuashangpinVO> selectListVO(@Param("ew") Wrapper<XianhuashangpinEntity> wrapper);
	
	XianhuashangpinVO selectVO(@Param("ew") Wrapper<XianhuashangpinEntity> wrapper);
	
	List<XianhuashangpinView> selectListView(@Param("ew") Wrapper<XianhuashangpinEntity> wrapper);

	List<XianhuashangpinView> selectListView(Pagination page,@Param("ew") Wrapper<XianhuashangpinEntity> wrapper);

	
	XianhuashangpinView selectView(@Param("ew") Wrapper<XianhuashangpinEntity> wrapper);
	

}
