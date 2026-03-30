package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.XianhualeixingEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.XianhualeixingVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.XianhualeixingView;


/**
 * 鲜花类型
 *
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
public interface XianhualeixingService extends IService<XianhualeixingEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<XianhualeixingVO> selectListVO(Wrapper<XianhualeixingEntity> wrapper);
   	
   	XianhualeixingVO selectVO(@Param("ew") Wrapper<XianhualeixingEntity> wrapper);
   	
   	List<XianhualeixingView> selectListView(Wrapper<XianhualeixingEntity> wrapper);
   	
   	XianhualeixingView selectView(@Param("ew") Wrapper<XianhualeixingEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<XianhualeixingEntity> wrapper);

   	

}

