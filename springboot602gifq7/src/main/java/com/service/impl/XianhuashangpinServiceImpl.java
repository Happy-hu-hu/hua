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


import com.dao.XianhuashangpinDao;
import com.entity.XianhuashangpinEntity;
import com.service.XianhuashangpinService;
import com.entity.vo.XianhuashangpinVO;
import com.entity.view.XianhuashangpinView;

@Service("xianhuashangpinService")
public class XianhuashangpinServiceImpl extends ServiceImpl<XianhuashangpinDao, XianhuashangpinEntity> implements XianhuashangpinService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<XianhuashangpinEntity> page = this.selectPage(
                new Query<XianhuashangpinEntity>(params).getPage(),
                new EntityWrapper<XianhuashangpinEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<XianhuashangpinEntity> wrapper) {
		  Page<XianhuashangpinView> page =new Query<XianhuashangpinView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<XianhuashangpinVO> selectListVO(Wrapper<XianhuashangpinEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public XianhuashangpinVO selectVO(Wrapper<XianhuashangpinEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<XianhuashangpinView> selectListView(Wrapper<XianhuashangpinEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public XianhuashangpinView selectView(Wrapper<XianhuashangpinEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
