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


import com.dao.DiscussxianhuashangpinDao;
import com.entity.DiscussxianhuashangpinEntity;
import com.service.DiscussxianhuashangpinService;
import com.entity.vo.DiscussxianhuashangpinVO;
import com.entity.view.DiscussxianhuashangpinView;

@Service("discussxianhuashangpinService")
public class DiscussxianhuashangpinServiceImpl extends ServiceImpl<DiscussxianhuashangpinDao, DiscussxianhuashangpinEntity> implements DiscussxianhuashangpinService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<DiscussxianhuashangpinEntity> page = this.selectPage(
                new Query<DiscussxianhuashangpinEntity>(params).getPage(),
                new EntityWrapper<DiscussxianhuashangpinEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<DiscussxianhuashangpinEntity> wrapper) {
		  Page<DiscussxianhuashangpinView> page =new Query<DiscussxianhuashangpinView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}

    
    @Override
	public List<DiscussxianhuashangpinVO> selectListVO(Wrapper<DiscussxianhuashangpinEntity> wrapper) {
 		return baseMapper.selectListVO(wrapper);
	}
	
	@Override
	public DiscussxianhuashangpinVO selectVO(Wrapper<DiscussxianhuashangpinEntity> wrapper) {
 		return baseMapper.selectVO(wrapper);
	}
	
	@Override
	public List<DiscussxianhuashangpinView> selectListView(Wrapper<DiscussxianhuashangpinEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public DiscussxianhuashangpinView selectView(Wrapper<DiscussxianhuashangpinEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
