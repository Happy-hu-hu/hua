package com.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.utils.PageUtils;
import com.entity.PeisonganpaiEntity;
import java.util.List;
import java.util.Map;
import com.entity.vo.PeisonganpaiVO;
import org.apache.ibatis.annotations.Param;
import com.entity.view.PeisonganpaiView;


/**
 * 配送安排
 *
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
public interface PeisonganpaiService extends IService<PeisonganpaiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<PeisonganpaiVO> selectListVO(Wrapper<PeisonganpaiEntity> wrapper);
   	
   	PeisonganpaiVO selectVO(@Param("ew") Wrapper<PeisonganpaiEntity> wrapper);
   	
   	List<PeisonganpaiView> selectListView(Wrapper<PeisonganpaiEntity> wrapper);
   	
   	PeisonganpaiView selectView(@Param("ew") Wrapper<PeisonganpaiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<PeisonganpaiEntity> wrapper);

   	

}

