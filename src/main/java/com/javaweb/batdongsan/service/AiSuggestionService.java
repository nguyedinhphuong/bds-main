package com.javaweb.batdongsan.service;

import com.javaweb.batdongsan.model.request.AiSuggestRequest;
import com.javaweb.batdongsan.model.response.AiSuggestionResponse;

public interface AiSuggestionService {

    AiSuggestionResponse getSuggestionResponse(AiSuggestRequest  request);
}
