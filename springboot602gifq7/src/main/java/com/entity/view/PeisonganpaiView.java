package com.entity.view;

import com.entity.PeisonganpaiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.BeansException;
import java.math.BigDecimal;

import java.io.Serializable;
import com.utils.EncryptUtil;
 

/**
 * 配送安排
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2026-02-04 16:41:19
 */
@TableName("peisonganpai")
public class PeisonganpaiView  extends PeisonganpaiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public PeisonganpaiView(){
	}
 
 	public PeisonganpaiView(PeisonganpaiEntity peisonganpaiEntity){
 	try {
			BeanUtils.copyProperties(this, peisonganpaiEntity);
		} catch (BeansException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}


}
