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

import com.entity.QianshouxinxiEntity;
import com.entity.view.QianshouxinxiView;

import com.service.QianshouxinxiService;
import com.utils.PageUtils;
import com.utils.R;
import com.utils.MPUtil;
import com.utils.MapUtils;
import com.utils.CommonUtil;
import java.io.IOException;

/**
 * 签收信息
 * 后端接口
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
@RestController
@RequestMapping("/qianshouxinxi")
public class QianshouxinxiController {
    @Autowired
    private QianshouxinxiService qianshouxinxiService;










    /**
     * 后台列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,QianshouxinxiEntity qianshouxinxi,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yonghu")) {
			qianshouxinxi.setZhanghao((String)request.getSession().getAttribute("username"));
		}
        //设置查询条件
        EntityWrapper<QianshouxinxiEntity> ew = new EntityWrapper<QianshouxinxiEntity>();


        //查询结果
		PageUtils page = qianshouxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, qianshouxinxi), params), params));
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
    public R list(@RequestParam Map<String, Object> params,QianshouxinxiEntity qianshouxinxi,
                @RequestParam(required = false) Double buynumberstart,
                @RequestParam(required = false) Double buynumberend,
                @RequestParam(required = false) Double pricestart,
                @RequestParam(required = false) Double priceend,
                @RequestParam(required = false) Double totalstart,
                @RequestParam(required = false) Double totalend,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date qianshoushijianstart,
                @RequestParam(required = false) @DateTimeFormat(pattern="yyyy-MM-dd HH:mm:ss") Date qianshoushijianend,
		HttpServletRequest request){
        //设置查询条件
        EntityWrapper<QianshouxinxiEntity> ew = new EntityWrapper<QianshouxinxiEntity>();
        if(buynumberstart!=null) ew.ge("buynumber", buynumberstart);
        if(buynumberend!=null) ew.le("buynumber", buynumberend);
        if(pricestart!=null) ew.ge("price", pricestart);
        if(priceend!=null) ew.le("price", priceend);
        if(totalstart!=null) ew.ge("total", totalstart);
        if(totalend!=null) ew.le("total", totalend);
        if(qianshoushijianstart!=null) ew.ge("qianshoushijian", qianshoushijianstart);
        if(qianshoushijianend!=null) ew.le("qianshoushijian", qianshoushijianend);

        //查询结果
		PageUtils page = qianshouxinxiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, qianshouxinxi), params), params));
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(page,deSens);
        return R.ok().put("data", page);
    }




	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( QianshouxinxiEntity qianshouxinxi){
       	EntityWrapper<QianshouxinxiEntity> ew = new EntityWrapper<QianshouxinxiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( qianshouxinxi, "qianshouxinxi"));
        return R.ok().put("data", qianshouxinxiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(QianshouxinxiEntity qianshouxinxi){
        EntityWrapper< QianshouxinxiEntity> ew = new EntityWrapper< QianshouxinxiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( qianshouxinxi, "qianshouxinxi"));
		QianshouxinxiView qianshouxinxiView =  qianshouxinxiService.selectView(ew);
		return R.ok("查询签收信息成功").put("data", qianshouxinxiView);
    }

    /**
     * 后台详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        QianshouxinxiEntity qianshouxinxi = qianshouxinxiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(qianshouxinxi,deSens);
        return R.ok().put("data", qianshouxinxi);
    }

    /**
     * 前台详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        QianshouxinxiEntity qianshouxinxi = qianshouxinxiService.selectById(id);
        Map<String, String> deSens = new HashMap<>();
        //给需要脱敏的字段脱敏
        DeSensUtil.desensitize(qianshouxinxi,deSens);
        return R.ok().put("data", qianshouxinxi);
    }




    /**
     * 后台保存
     */
    @RequestMapping("/save")
    @SysLog("新增签收信息")
    public R save(@RequestBody QianshouxinxiEntity qianshouxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(qianshouxinxi);
        qianshouxinxiService.insert(qianshouxinxi);
        return R.ok().put("data",qianshouxinxi.getId());
    }

    /**
     * 前台保存
     */
    @SysLog("新增签收信息")
    @RequestMapping("/add")
    public R add(@RequestBody QianshouxinxiEntity qianshouxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(qianshouxinxi);
        qianshouxinxiService.insert(qianshouxinxi);
        return R.ok().put("data",qianshouxinxi.getId());
    }





    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    @SysLog("修改签收信息")
    public R update(@RequestBody QianshouxinxiEntity qianshouxinxi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(qianshouxinxi);
        //全部更新
        qianshouxinxiService.updateById(qianshouxinxi);
        return R.ok();
    }





    /**
     * 删除
     */
    @RequestMapping("/delete")
    @SysLog("删除签收信息")
    public R delete(@RequestBody Long[] ids){
        qianshouxinxiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }










}
