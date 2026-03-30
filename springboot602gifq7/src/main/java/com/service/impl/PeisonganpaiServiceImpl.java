package com.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.utils.PageUtils;
import com.utils.Query;


import com.dao.PeisonganpaiDao;
import com.entity.PeisonganpaiEntity;
import com.service.PeisonganpaiService;
import com.entity.vo.PeisonganpaiVO;
import com.entity.view.PeisonganpaiView;

@Service("peisonganpaiService")
public class PeisonganpaiServiceImpl extends ServiceImpl<PeisonganpaiDao, PeisonganpaiEntity> implements PeisonganpaiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<PeisonganpaiEntity> page = this.selectPage(
                new Query<PeisonganpaiEntity>(params).getPage(),
                new EntityWrapper<PeisonganpaiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<PeisonganpaiEntity> wrapper) {
		  Page<PeisonganpaiView> page =new Query<PeisonganpaiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<PeisonganpaiVO> selectListVO(Wrapper<PeisonganpaiEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public PeisonganpaiVO selectVO(Wrapper<PeisonganpaiEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<PeisonganpaiView> selectListView(Wrapper<PeisonganpaiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public PeisonganpaiView selectView(Wrapper<PeisonganpaiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
