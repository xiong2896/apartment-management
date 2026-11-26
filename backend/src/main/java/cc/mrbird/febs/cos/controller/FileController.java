package cc.mrbird.febs.cos.controller;

import cc.mrbird.febs.common.utils.FileUtil;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import java.io.File;

@Controller
@RequestMapping("/file")
public class FileController {

    /** 上传目录，由 application.yml 的 file.upload-path 配置 */
    @Value("${file.upload-path}")
    private String uploadPath;

    /**
     * 文件上传
     * 兼容前端 a-upload 默认字段名 file，以及旧代码里的 avatar
     *
     * @param file   上传的文件（字段名 file）
     * @param avatar 上传的文件（字段名 avatar）
     * @return 文件名称
     */
    @ResponseBody
    @RequestMapping("/fileUpload")
    public String upload(@RequestParam(value = "file", required = false) MultipartFile file,
                         @RequestParam(value = "avatar", required = false) MultipartFile avatar) {
        MultipartFile upload = file != null ? file : avatar;
        if (upload == null || upload.isEmpty()) {
            return "上传失败：未接收到文件";
        }
        File dir = new File(uploadPath);
        if (!dir.exists() && !dir.mkdirs()) {
            return "上传失败：无法创建目录 " + uploadPath;
        }
        String newFileName = FileUtil.upload(upload, uploadPath, upload.getOriginalFilename());
        return newFileName != null ? newFileName : "上传失败";
    }

}
