package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.XianhuashangpinEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.XianhuashangpinVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.XianhuashangpinView;


/**
 * 鲜花商品
 *
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
public interface XianhuashangpinService extends IService<XianhuashangpinEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<XianhuashangpinVO> selectListVO(Wrapper<XianhuashangpinEntity> wrapper);
   	
   	XianhuashangpinVO selectVO(@Param("ew") Wrapper<XianhuashangpinEntity> wrapper);
   	
   	List<XianhuashangpinView> selectListView(Wrapper<XianhuashangpinEntity> wrapper);
   	
   	XianhuashangpinView selectView(@Param("ew") Wrapper<XianhuashangpinEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<XianhuashangpinEntity> wrapper);

   	

}

