package com.javaweb.batdongsan.service.impl;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.node.ArrayNode;
import com.fasterxml.jackson.databind.node.ObjectNode;
import com.javaweb.batdongsan.model.request.AiSuggestRequest;
import com.javaweb.batdongsan.model.response.AiSuggestionResponse;
import com.javaweb.batdongsan.service.AiSuggestionService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.util.UriComponentsBuilder;

import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

@Slf4j
@Service
@RequiredArgsConstructor
public class AiSuggestionServiceImpl implements AiSuggestionService {

    private final RestTemplate restTemplate;
    private final ObjectMapper objectMapper;

    @Value("${gemini.api.url}")
    private String apiUrl;

    @Value("${gemini.api.key}")
    private String apiKey;

    @Override
    public AiSuggestionResponse getSuggestionResponse(AiSuggestRequest request) {
        try {
            validateRequest(request);
            String prompt = buildPrompt(request);
            String aiResponse = callGeminiAPI(prompt);
            return parseResponse(aiResponse);
        } catch (Exception e) {
            log.error("Lỗi AI Service: {}", e.getMessage());
            return createFallbackResponse();
        }
    }

    private void validateRequest(AiSuggestRequest request) {
        if (request.getPrice() == null || request.getCategoryName() == null) {
            throw new IllegalArgumentException("Dữ liệu đầu vào không đủ");
        }
    }

    private String callGeminiAPI(String prompt) {
        try {
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);


            ObjectNode contentPart = objectMapper.createObjectNode();
            contentPart.put("text", prompt);

            ObjectNode parts = objectMapper.createObjectNode();
            ArrayNode partsArray = objectMapper.createArrayNode();
            partsArray.add(contentPart);
            parts.set("parts", partsArray);

            ArrayNode contents = objectMapper.createArrayNode();
            ObjectNode contentWrapper = objectMapper.createObjectNode();
            contentWrapper.set("parts", partsArray);
            contents.add(contentWrapper);


            ObjectNode generationConfig = objectMapper.createObjectNode();

            generationConfig.put("responseMimeType", "application/json");

            generationConfig.put("maxOutputTokens", 65000);

            generationConfig.put("temperature", 0.7);

            ObjectNode requestBodyNode = objectMapper.createObjectNode();
            requestBodyNode.set("contents", contents);
            requestBodyNode.set("generationConfig", generationConfig);

            String jsonBody = objectMapper.writeValueAsString(requestBodyNode);

            HttpEntity<String> entity = new HttpEntity<>(jsonBody, headers);

            String finalUrl = apiUrl;
            if (!apiUrl.contains("key=")) {
                finalUrl = UriComponentsBuilder.fromHttpUrl(apiUrl)
                        .queryParam("key", apiKey)
                        .toUriString();
            }

            log.info("Calling Gemini 2.5 Flash API...");
            return restTemplate.postForObject(finalUrl, entity, String.class);

        } catch (Exception e) {
            throw new RuntimeException("Lỗi gọi Gemini: " + e.getMessage());
        }
    }


    private AiSuggestionResponse parseResponse(String jsonResponse) {
        try {
            JsonNode root = objectMapper.readTree(jsonResponse);
            JsonNode candidates = root.path("candidates");

            // 1. Kiểm tra candidates
            if (candidates.isMissingNode() || candidates.isEmpty()) {
                log.error("Gemini Response Error (No candidates): {}", jsonResponse);
                throw new RuntimeException("API không trả về candidates");
            }

            JsonNode firstCandidate = candidates.get(0);
            JsonNode content = firstCandidate.path("content");
            JsonNode parts = content.path("parts");

            // 2. Kiểm tra parts
            // Nếu parts rỗng, nghĩa là AI từ chối trả lời
            if (parts.isMissingNode() || parts.isEmpty()) {
                String finishReason = firstCandidate.path("finishReason").asText("UNKNOWN");
                log.warn("Gemini từ chối trả lời. FinishReason: {}", finishReason);
                throw new RuntimeException("AI từ chối tạo nội dung. Lý do: " + finishReason);
            }

            // 3. Lấy text
            String text = parts.get(0).path("text").asText();
            if (text == null || text.trim().isEmpty()) {
                throw new RuntimeException("Gemini trả về text rỗng");
            }


            String cleanJson = text.trim();
            if (cleanJson.startsWith("```json")) {
                cleanJson = cleanJson.substring(7);
            } else if (cleanJson.startsWith("```")) {
                cleanJson = cleanJson.substring(3);
            }
            if (cleanJson.endsWith("```")) {
                cleanJson = cleanJson.substring(0, cleanJson.length() - 3);
            }

            return objectMapper.readValue(cleanJson.trim(), AiSuggestionResponse.class);

        } catch (Exception e) {
            log.error("Lỗi parse response: {}", e.getMessage());
            return createFallbackResponse();
        }
    }

    private AiSuggestionResponse createFallbackResponse() {
        List<AiSuggestionResponse.Suggestion> list = new ArrayList<>();
        list.add(new AiSuggestionResponse.Suggestion(
                "Tiêu đề mẫu (Do AI đang bận)",
                "<p>Hệ thống đang gặp gián đoạn kết nối với AI. Vui lòng thử lại sau hoặc tự nhập mô tả.</p>",
                "Lỗi kết nối hệ thống"
        ));
        return new AiSuggestionResponse(list);
    }

    private String buildPrompt(AiSuggestRequest req) {

        NumberFormat vnd = NumberFormat.getInstance(new Locale("vi", "VN"));
        StringBuilder prompt = new StringBuilder();

        prompt.append("Bạn là chuyên gia tư vấn bất động sản chuyên nghiệp tại Việt Nam.\n");
        prompt.append("Nhiệm vụ: Tạo 3 gợi ý tiêu đề và mô tả hấp dẫn cho tin đăng bất động sản.\n\n");

        prompt.append("=== THÔNG TIN BẤT ĐỘNG SẢN ===\n");
        prompt.append(String.format("- Loại hình: %s %s\n",
                req.getCategoryName(),
                req.getTypeName() != null ? req.getTypeName() : ""));

        if (req.getPrice() != null) {
            prompt.append(String.format("- Giá: %s VNĐ\n", vnd.format(req.getPrice())));
        }

        prompt.append(String.format("- Diện tích: %.1f m²\n", req.getArea()));
        prompt.append(String.format("- Địa chỉ: %s, %s, %s\n",
                req.getAddress() != null ? req.getAddress() : "",
                req.getDistrict() != null ? req.getDistrict() : "",
                req.getCity() != null ? req.getCity() : ""));

        // Thông tin chi tiết

        if (req.getRoom() != null && req.getRoom() > 0) {
            prompt.append(String.format("- Phòng ngủ: %d phòng\n", req.getRoom()));
        }
        if (req.getBathroom() != null && req.getBathroom() > 0) {
            prompt.append(String.format("- Phòng tắm: %d phòng\n", req.getBathroom()));
        }
        if (req.getFloorCount() != null && req.getFloorCount() > 0) {
            prompt.append(String.format("- Số tầng: %d tầng\n", req.getFloorCount()));
        }
        if (req.getDirection() != null) {
            prompt.append(String.format("- Hướng nhà: %s\n", req.getDirection()));
        }
        if (req.getProjectName() != null && !req.getProjectName().isEmpty()) {
            prompt.append(String.format("- Dự án: %s\n", req.getProjectName()));
        }
        if (req.getFurniture() != null && !req.getFurniture().isEmpty()) {
            prompt.append(String.format("- Nội thất: %s\n", req.getFurniture()));
        }

        if (req.getUserName() != null && req.getUserEmail() != null && req.getUserPhone() != null) {
            prompt.append(String.format("- Liên hệ ngay chính chủ: %s, email : %s , SĐT: %s\n",
                    req.getUserName(),
                    req.getUserEmail(),
                    req.getUserPhone()));
        }

        prompt.append("\n=== YÊU CẦU TRẢ VỀ ĐÚNG 1 ĐOẠN HTML ĐẸP (không giải thích, không code block) ===\n");
        prompt.append("Dùng thẻ <h2>, <h3>, <p>, <strong>, <br> để format đẹp như tin đăng chuyên nghiệp.\n");
        prompt.append("Bắt đầu bằng tiêu đề <h2>, sau đó mô tả chi tiết, kết thúc bằng lời kêu gọi hành động + số điện thoại.\n\n");

        prompt.append("Ví dụ cấu trúc bắt buộc:\n");
        prompt.append("<h2>TIÊU ĐỀ HẤP DẪN CÓ GIÁ + DIỆN TÍCH + TỪ KHÓA HOT</h2>\n");
        prompt.append("<h3>Thông tin chi tiết</h3>\n");
        prompt.append("<p> <strong> - Diện tích</strong>... </p><p> <strong>- Mặt tiền </strong>... </p>...\n");
        ;
        prompt.append("<p><strong>Điểm nổi bật:</strong> ... </p>\n");
        prompt.append("<p><strong>Liên hệ ngay chính chủ:</strong> ... </p>\n");

        prompt.append("=== FORMAT JSON ===\n");
        prompt.append("Trả về CHÍNH XÁC format JSON sau (không thêm text):\n");
        prompt.append("{\n");
        prompt.append("  \"suggestions\": [\n");
        prompt.append("    {\n");
        prompt.append("      \"title\": \"...\",\n");
        prompt.append("      \"description\": \"...\",\n");
        prompt.append("      \"reasoning\": \"...\"\n");
        prompt.append("    }\n");
        prompt.append("  ]\n");
        prompt.append("}\n");

        return prompt.toString();
    }
}