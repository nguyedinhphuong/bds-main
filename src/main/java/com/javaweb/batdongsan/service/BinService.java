// BinService.java
package com.javaweb.batdongsan.service;

import com.javaweb.batdongsan.model.request.BinFilterRequest;
import com.javaweb.batdongsan.model.response.BinResponse;

import java.util.List;
import java.util.Map;

public interface BinService {
    List<BinResponse> getDeletedProperties();
    void restore(Long id);
    void restoreMultiple(List<Long> ids);
    void permanentDelete(Long id);
    void permanentDeleteMultiple(List<Long> ids);
}