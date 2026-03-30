package com.dao;

import com.entity.DiscussxianhuashangpinEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.entity.vo.DiscussxianhuashangpinVO;
import com.entity.view.DiscussxianhuashangpinView;


/**
 * 鲜花商品评论
 * 
 * @author 
 * @email 
 * @date 2026-02-04 16:41:20
 */
public interface DiscussxianhuashangpinDao extends BaseMapper<DiscussxianhuashangpinEntity> {
	
	List<DiscussxianhuashangpinVO> selectListVO(@Param("ew") Wrapper<DiscussxianhuashangpinEntity> wrapper);
	
	DiscussxianhuashangpinVO selectVO(@Param("ew") Wrapper<DiscussxianhuashangpinEntity> wrapper);
	
	List<DiscussxianhuashangpinView> selectListView(@Param("ew") Wrapper<DiscussxianhuashangpinEntity> wrapper);

	List<DiscussxianhuashangpinView> selectListView(Pagination page,@Param("ew") Wrapper<DiscussxianhuashangpinEntity> wrapper);

	
	DiscussxianhuashangpinView selectView(@Param("ew") Wrapper<DiscussxianhuashangpinEntity> wrapper);
	

}
