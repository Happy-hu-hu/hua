package com.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.*;
import java.lang.*;
import java.math.*;
import com.utils.*;
import java.util.stream.Collectors;
import javax.servlet.http.HttpServletRequest;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.annotation.IgnoreAuth;
import com.annotation.SysLog;

import com.entity.XianhualeixingEntity;
import com.entity.view.XianhualeixingView;

import com.service.XianhualeixingService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 鲜花类型
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
@RestController
@RequestMapping("/xianhualeixing")
public class XianhualeixingController {
    @Autowired
    private XianhualeixingService xianhualeixingService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,XianhualeixingEntity xianhualeixing,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<XianhualeixingEntity> ew = new EntityWrapper<XianhualeixingEntity>();


        //查询结果
		PageUtils page = xianhualeixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xianhualeixing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }


    /**
     * 前台列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,XianhualeixingEntity xianhualeixing,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<XianhualeixingEntity> ew = new EntityWrapper<XianhualeixingEntity>();

        //查询结果
		PageUtils page = xianhualeixingService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, xianhualeixing), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( XianhualeixingEntity xianhualeixing){
       	EntityWrapper<XianhualeixingEntity> ew = new EntityWrapper<XianhualeixingEntity>();
      	ew.allEq(MPUtil.allEQMapPre( xianhualeixing, "xianhualeixing"));
        return R.ok().put("data", xianhualeixingService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(XianhualeixingEntity xianhualeixing){
        EntityWrapper< XianhualeixingEntity> ew = new EntityWrapper< XianhualeixingEntity>();
 		ew.allEq(MPUtil.allEQMapPre( xianhualeixing, "xianhualeixing"));
		XianhualeixingView xianhualeixingView =  xianhualeixingService.selectView(ew);
		return R.ok("查询鲜花类型成功").put("data", xianhualeixingView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        XianhualeixingEntity xianhualeixing = xianhualeixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(xianhualeixing,deSens);
        return R.ok().put("data", xianhualeixing);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        XianhualeixingEntity xianhualeixing = xianhualeixingService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(xianhualeixing,deSens);
        return R.ok().put("data", xianhualeixing);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增鲜花类型")
    public R save(@RequestBody XianhualeixingEntity xianhualeixing, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(xianhualeixingService.selectCount(new EntityWrapper<XianhualeixingEntity>().eq("xianhualeixing", xianhualeixing.getXianhualeixing()))>0) {
            return R.error("鲜花类型已存在");
        }
        //ValidatorUtils.validateEntity(xianhualeixing);
        xianhualeixingService.insert(xianhualeixing);
        return R.ok().put("data",xianhualeixing.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增鲜花类型")
    @RequestMapping("/add")
    public R add(@RequestBody XianhualeixingEntity xianhualeixing, HttpServletRequest request){
        //验证字段唯一性，否则返回错误信息
        if(xianhualeixingService.selectCount(new EntityWrapper<XianhualeixingEntity>().eq("xianhualeixing", xianhualeixing.getXianhualeixing()))>0) {
            return R.error("鲜花类型已存在");
        }
        //ValidatorUtils.validateEntity(xianhualeixing);
        xianhualeixingService.insert(xianhualeixing);
        return R.ok().put("data",xianhualeixing.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改鲜花类型")
    public R update(@RequestBody XianhualeixingEntity xianhualeixing, HttpServletRequest request){
        //ValidatorUtils.validateEntity(xianhualeixing);
        //验证字段唯一性，否则返回错误信息
        if(xianhualeixingService.selectCount(new EntityWrapper<XianhualeixingEntity>().ne("id", xianhualeixing.getId()).eq("xianhualeixing", xianhualeixing.getXianhualeixing()))>0) {
            return R.error("鲜花类型已存在");
        }
        //全部更新
        xianhualeixingService.updateById(xianhualeixing);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除鲜花类型")
    public R delete(@RequestBody Long[] ids){
        xianhualeixingService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
