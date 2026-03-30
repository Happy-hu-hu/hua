package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.DiscussxianhuashangpinEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.DiscussxianhuashangpinVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.DiscussxianhuashangpinView;


/**
 * 鲜花商品评论
 *
 * @author 
 * @email 
 * @date 2026-02-04 16:41:20
 */
public interface DiscussxianhuashangpinService extends IService<DiscussxianhuashangpinEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<DiscussxianhuashangpinVO> selectListVO(Wrapper<DiscussxianhuashangpinEntity> wrapper);
   	
   	DiscussxianhuashangpinVO selectVO(@Param("ew") Wrapper<DiscussxianhuashangpinEntity> wrapper);
   	
   	List<DiscussxianhuashangpinView> selectListView(Wrapper<DiscussxianhuashangpinEntity> wrapper);
   	
   	DiscussxianhuashangpinView selectView(@Param("ew") Wrapper<DiscussxianhuashangpinEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<DiscussxianhuashangpinEntity> wrapper);

   	

}

