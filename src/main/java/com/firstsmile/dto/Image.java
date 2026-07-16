package com.firstsmile.dto;

public class Image {
   private Integer image_id;
   private String file_path;
   private Integer product_id;
   public Integer getProduct_id() {
	return product_id;
}
   public void setProduct_id(Integer product_id) {
	this.product_id = product_id;
   }
   public Integer getImage_id() {
	return image_id;
   }
   public void setImage_id(Integer image_id) {
	this.image_id = image_id;
   }
   public String getFile_path() {
	return file_path;
   }
   public void setFile_path(String file_path) {
	this.file_path = file_path;
   }
   
}
