import '../models/word.dart';

class InitialWords {
  static List<Word> getAllWords() {
    List<Word> words = [];
    
    // Daily Conversation Words
    words.addAll(_getDailyConversationWords());
    
    // Emotions Words
    words.addAll(_getEmotionWords());
    
    // Opinion Words
    words.addAll(_getOpinionWords());
    
    // Business Words
    words.addAll(_getBusinessWords());
    
    // Travel Words
    words.addAll(_getTravelWords());
    
    // Food Words
    words.addAll(_getFoodWords());
    
    // Social Words
    words.addAll(_getSocialWords());
    
    // Time Words
    words.addAll(_getTimeWords());
    
    return words;
  }
  
  static List<Word> _getDailyConversationWords() {
    return [
      Word(
        english: 'actually',
        korean: '사실은, 실제로',
        pronunciation: 'ˈæktʃuəli',
        examples: [
          "Actually, I changed my mind.",
          "It's actually pretty good!",
          "I actually don't know."
        ],
        exampleTranslations: [
          "사실, 마음이 바뀌었어.",
          "실제로 꽤 좋아!",
          "사실 나도 몰라."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'basically',
        korean: '기본적으로, 간단히 말해서',
        pronunciation: 'ˈbeɪsɪkli',
        examples: [
          "Basically, it's not working.",
          "I'm basically done.",
          "It's basically the same thing."
        ],
        exampleTranslations: [
          "간단히 말해서, 작동 안 해.",
          "거의 다 끝났어.",
          "기본적으로 같은 거야."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'definitely',
        korean: '확실히, 당연히',
        pronunciation: 'ˈdefɪnətli',
        examples: [
          "I'll definitely come!",
          "Definitely worth it.",
          "That's definitely not right."
        ],
        exampleTranslations: [
          "꼭 갈게!",
          "확실히 그럴 만한 가치가 있어.",
          "그건 확실히 틀렸어."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'honestly',
        korean: '솔직히',
        pronunciation: 'ˈɑːnɪstli',
        examples: [
          "Honestly, I don't know.",
          "I'm honestly surprised.",
          "Honestly speaking, it's difficult."
        ],
        exampleTranslations: [
          "솔직히, 모르겠어.",
          "정말 놀랐어.",
          "솔직히 말해서, 어려워."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'literally',
        korean: '말 그대로, 정말로',
        pronunciation: 'ˈlɪtərəli',
        examples: [
          "I literally just got here.",
          "It's literally amazing!",
          "I'm literally dying of hunger."
        ],
        exampleTranslations: [
          "진짜 방금 도착했어.",
          "정말 놀라워!",
          "배고파 죽겠어."
        ],
        category: 'daily',
        difficulty: 3,
      ),
      Word(
        english: 'obviously',
        korean: '분명히, 당연히',
        pronunciation: 'ˈɑːbviəsli',
        examples: [
          "Obviously, that's wrong.",
          "He's obviously tired.",
          "Obviously, I agree."
        ],
        exampleTranslations: [
          "분명히, 그건 틀렸어.",
          "그는 분명히 피곤해.",
          "당연히 동의해."
        ],
        category: 'daily',
        difficulty: 3,
      ),
      Word(
        english: 'seriously',
        korean: '진짜로, 진지하게',
        pronunciation: 'ˈsɪriəsli',
        examples: [
          "Seriously? You're kidding!",
          "I'm seriously considering it.",
          "Take it seriously."
        ],
        exampleTranslations: [
          "진짜? 농담이지!",
          "진지하게 고려 중이야.",
          "진지하게 받아들여."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'apparently',
        korean: '듣자하니, ~인 것 같다',
        pronunciation: 'əˈpærəntli',
        examples: [
          "Apparently, he quit his job.",
          "It's apparently very popular.",
          "Apparently not."
        ],
        exampleTranslations: [
          "듣자하니, 그가 직장을 그만뒀대.",
          "꽤 인기 있는 것 같아.",
          "아닌 것 같아."
        ],
        category: 'daily',
        difficulty: 3,
      ),
      Word(
        english: 'probably',
        korean: '아마도',
        pronunciation: 'ˈprɑːbəbli',
        examples: [
          "I'll probably be late.",
          "It's probably nothing.",
          "She probably forgot."
        ],
        exampleTranslations: [
          "아마 늦을 거야.",
          "아마 아무것도 아닐 거야.",
          "그녀가 아마 잊었을 거야."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'exactly',
        korean: '정확히, 바로 그거야',
        pronunciation: 'ɪɡˈzæktli',
        examples: [
          "That's exactly what I mean!",
          "Exactly! You got it.",
          "Not exactly."
        ],
        exampleTranslations: [
          "바로 그게 내 말이야!",
          "정확해! 맞았어.",
          "꼭 그런 건 아니야."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'totally',
        korean: '완전히, 정말',
        pronunciation: 'ˈtoʊtəli',
        examples: [
          "I totally agree!",
          "That's totally different.",
          "I totally forgot!"
        ],
        exampleTranslations: [
          "완전 동의해!",
          "그건 완전히 달라.",
          "완전히 잊었어!"
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'absolutely',
        korean: '절대적으로, 당연하지',
        pronunciation: 'ˌæbsəˈluːtli',
        examples: [
          "Absolutely! No problem.",
          "That's absolutely right.",
          "Absolutely not!"
        ],
        exampleTranslations: [
          "당연하지! 문제없어.",
          "그게 절대적으로 맞아.",
          "절대 안 돼!"
        ],
        category: 'daily',
        difficulty: 3,
      ),
      Word(
        english: 'eventually',
        korean: '결국, 마침내',
        pronunciation: 'ɪˈventʃuəli',
        examples: [
          "I'll get there eventually.",
          "Eventually, it worked out.",
          "He'll understand eventually."
        ],
        exampleTranslations: [
          "결국 거기 도착할 거야.",
          "결국엔 잘 해결됐어.",
          "그도 결국 이해할 거야."
        ],
        category: 'daily',
        difficulty: 3,
      ),
      Word(
        english: 'anyway',
        korean: '어쨌든, 그런데',
        pronunciation: 'ˈeniweɪ',
        examples: [
          "Anyway, let's move on.",
          "I'm going anyway.",
          "Anyway, what's your plan?"
        ],
        exampleTranslations: [
          "어쨌든, 계속하자.",
          "어쨌든 난 갈 거야.",
          "그런데, 네 계획은 뭐야?"
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'though',
        korean: '하지만, 그래도',
        pronunciation: 'ðoʊ',
        examples: [
          "It's expensive, though.",
          "I like it though.",
          "Thanks though!"
        ],
        exampleTranslations: [
          "하지만 비싸.",
          "그래도 마음에 들어.",
          "그래도 고마워!"
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'kind of',
        korean: '약간, 어느 정도',
        pronunciation: 'kaɪnd əv',
        examples: [
          "I'm kind of tired.",
          "It's kind of weird.",
          "Kind of, yeah."
        ],
        exampleTranslations: [
          "좀 피곤해.",
          "약간 이상해.",
          "어느 정도는, 응."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'sort of',
        korean: '일종의, 약간',
        pronunciation: 'sɔːrt əv',
        examples: [
          "I sort of understand.",
          "It's sort of difficult.",
          "Sort of like that."
        ],
        exampleTranslations: [
          "어느 정도 이해해.",
          "약간 어려워.",
          "그런 느낌이야."
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'figure out',
        korean: '알아내다, 해결하다',
        pronunciation: 'ˈfɪɡjər aʊt',
        examples: [
          "I'll figure it out.",
          "Did you figure out the problem?",
          "Let's figure this out together."
        ],
        exampleTranslations: [
          "내가 알아낼게.",
          "문제를 해결했어?",
          "함께 해결해보자."
        ],
        category: 'daily',
        difficulty: 3,
      ),
      Word(
        english: 'hang out',
        korean: '놀다, 시간을 보내다',
        pronunciation: 'hæŋ aʊt',
        examples: [
          "Let's hang out sometime!",
          "We're just hanging out.",
          "Want to hang out this weekend?"
        ],
        exampleTranslations: [
          "언제 한번 놀자!",
          "그냥 놀고 있어.",
          "이번 주말에 놀래?"
        ],
        category: 'daily',
        difficulty: 2,
      ),
      Word(
        english: 'make sense',
        korean: '이해가 되다, 말이 되다',
        pronunciation: 'meɪk sens',
        examples: [
          "Does that make sense?",
          "It doesn't make sense.",
          "That makes perfect sense!"
        ],
        exampleTranslations: [
          "이해가 돼?",
          "말이 안 돼.",
          "완전히 이해가 돼!"
        ],
        category: 'daily',
        difficulty: 2,
      ),
    ];
  }
  
  static List<Word> _getEmotionWords() {
    return [
      Word(
        english: 'frustrated',
        korean: '좌절한, 답답한',
        pronunciation: 'ˈfrʌstreɪtɪd',
        examples: [
          "I'm so frustrated!",
          "Don't get frustrated.",
          "It's really frustrating."
        ],
        exampleTranslations: [
          "너무 답답해!",
          "좌절하지 마.",
          "정말 답답해."
        ],
        category: 'emotions',
        difficulty: 3,
      ),
      Word(
        english: 'excited',
        korean: '신난, 흥분한',
        pronunciation: 'ɪkˈsaɪtɪd',
        examples: [
          "I'm so excited!",
          "Are you excited?",
          "This is exciting!"
        ],
        exampleTranslations: [
          "너무 신나!",
          "기대돼?",
          "이거 신나는데!"
        ],
        category: 'emotions',
        difficulty: 2,
      ),
      Word(
        english: 'overwhelmed',
        korean: '압도된, 벅찬',
        pronunciation: 'ˌoʊvərˈwelmd',
        examples: [
          "I feel overwhelmed.",
          "Don't be overwhelmed.",
          "It's overwhelming."
        ],
        exampleTranslations: [
          "벅차게 느껴져.",
          "너무 부담스러워하지 마.",
          "압도적이야."
        ],
        category: 'emotions',
        difficulty: 4,
      ),
      Word(
        english: 'annoyed',
        korean: '짜증난',
        pronunciation: 'əˈnɔɪd',
        examples: [
          "I'm getting annoyed.",
          "She looks annoyed.",
          "That's annoying!"
        ],
        exampleTranslations: [
          "짜증나기 시작해.",
          "그녀가 짜증난 것 같아.",
          "짜증나네!"
        ],
        category: 'emotions',
        difficulty: 2,
      ),
      Word(
        english: 'relieved',
        korean: '안도한',
        pronunciation: 'rɪˈliːvd',
        examples: [
          "I'm so relieved!",
          "What a relief!",
          "You must be relieved."
        ],
        exampleTranslations: [
          "정말 안도했어!",
          "다행이야!",
          "안도했겠네."
        ],
        category: 'emotions',
        difficulty: 3,
      ),
      Word(
        english: 'embarrassed',
        korean: '당황한, 부끄러운',
        pronunciation: 'ɪmˈbærəst',
        examples: [
          "I'm so embarrassed!",
          "Don't be embarrassed.",
          "How embarrassing!"
        ],
        exampleTranslations: [
          "너무 부끄러워!",
          "당황하지 마.",
          "얼마나 창피한지!"
        ],
        category: 'emotions',
        difficulty: 3,
      ),
      Word(
        english: 'anxious',
        korean: '불안한, 초조한',
        pronunciation: 'ˈæŋkʃəs',
        examples: [
          "I'm feeling anxious.",
          "Don't be anxious.",
          "It makes me anxious."
        ],
        exampleTranslations: [
          "불안해.",
          "불안해하지 마.",
          "그게 날 불안하게 해."
        ],
        category: 'emotions',
        difficulty: 3,
      ),
      Word(
        english: 'disappointed',
        korean: '실망한',
        pronunciation: 'ˌdɪsəˈpɔɪntɪd',
        examples: [
          "I'm disappointed.",
          "Don't be disappointed.",
          "That's disappointing."
        ],
        exampleTranslations: [
          "실망했어.",
          "실망하지 마.",
          "실망스럽네."
        ],
        category: 'emotions',
        difficulty: 3,
      ),
      Word(
        english: 'stressed',
        korean: '스트레스 받는',
        pronunciation: 'strest',
        examples: [
          "I'm so stressed out!",
          "Don't stress about it.",
          "Work is stressing me out."
        ],
        exampleTranslations: [
          "스트레스 너무 받아!",
          "그것 때문에 스트레스 받지 마.",
          "일 때문에 스트레스 받아."
        ],
        category: 'emotions',
        difficulty: 2,
      ),
      Word(
        english: 'confident',
        korean: '자신 있는',
        pronunciation: 'ˈkɑːnfɪdənt',
        examples: [
          "I'm confident we can do it.",
          "Be more confident!",
          "You sound confident."
        ],
        exampleTranslations: [
          "우리가 할 수 있다고 확신해.",
          "더 자신감 가져!",
          "자신 있어 보이네."
        ],
        category: 'emotions',
        difficulty: 3,
      ),
      Word(
        english: 'nervous',
        korean: '긴장한',
        pronunciation: 'ˈnɜːrvəs',
        examples: [
          "I'm a bit nervous.",
          "Don't be nervous!",
          "Why are you nervous?"
        ],
        exampleTranslations: [
          "좀 긴장돼.",
          "긴장하지 마!",
          "왜 긴장해?"
        ],
        category: 'emotions',
        difficulty: 2,
      ),
      Word(
        english: 'grateful',
        korean: '감사한',
        pronunciation: 'ˈɡreɪtfl',
        examples: [
          "I'm so grateful!",
          "I'm grateful for your help.",
          "We should be grateful."
        ],
        exampleTranslations: [
          "정말 감사해!",
          "도와줘서 고마워.",
          "우리는 감사해야 해."
        ],
        category: 'emotions',
        difficulty: 3,
      ),
      Word(
        english: 'jealous',
        korean: '질투하는',
        pronunciation: 'ˈdʒeləs',
        examples: [
          "I'm so jealous!",
          "Don't be jealous.",
          "Are you jealous?"
        ],
        exampleTranslations: [
          "너무 부러워!",
          "질투하지 마.",
          "질투나?"
        ],
        category: 'emotions',
        difficulty: 2,
      ),
      Word(
        english: 'proud',
        korean: '자랑스러운',
        pronunciation: 'praʊd',
        examples: [
          "I'm proud of you!",
          "You should be proud.",
          "That's something to be proud of."
        ],
        exampleTranslations: [
          "네가 자랑스러워!",
          "자랑스러워해도 돼.",
          "그건 자랑스러워할 만해."
        ],
        category: 'emotions',
        difficulty: 2,
      ),
      Word(
        english: 'confused',
        korean: '혼란스러운',
        pronunciation: 'kənˈfjuːzd',
        examples: [
          "I'm confused.",
          "This is confusing.",
          "You look confused."
        ],
        exampleTranslations: [
          "헷갈려.",
          "이거 헷갈려.",
          "헷갈려 보이네."
        ],
        category: 'emotions',
        difficulty: 2,
      ),
    ];
  }
  
  static List<Word> _getOpinionWords() {
    return [
      Word(
        english: 'agree',
        korean: '동의하다',
        pronunciation: 'əˈɡriː',
        examples: [
          "I totally agree!",
          "I couldn't agree more.",
          "Do you agree?"
        ],
        exampleTranslations: [
          "완전 동의해!",
          "더 이상 동의할 수 없을 정도야.",
          "동의해?"
        ],
        category: 'opinions',
        difficulty: 2,
      ),
      Word(
        english: 'disagree',
        korean: '동의하지 않다',
        pronunciation: 'ˌdɪsəˈɡriː',
        examples: [
          "I disagree with that.",
          "Let's agree to disagree.",
          "I have to disagree."
        ],
        exampleTranslations: [
          "그건 동의 안 해.",
          "서로 의견이 다른 걸로 하자.",
          "동의할 수 없어."
        ],
        category: 'opinions',
        difficulty: 2,
      ),
      Word(
        english: 'suppose',
        korean: '~라고 생각하다',
        pronunciation: 'səˈpoʊz',
        examples: [
          "I suppose so.",
          "I suppose you're right.",
          "Suppose we try this?"
        ],
        exampleTranslations: [
          "그런 것 같아.",
          "네 말이 맞는 것 같아.",
          "이걸 시도해보면 어때?"
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'assume',
        korean: '추측하다, 가정하다',
        pronunciation: 'əˈsuːm',
        examples: [
          "I assume you know.",
          "Don't assume anything.",
          "I assumed wrong."
        ],
        exampleTranslations: [
          "네가 알고 있다고 생각해.",
          "아무것도 추측하지 마.",
          "내가 잘못 추측했어."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'doubt',
        korean: '의심하다',
        pronunciation: 'daʊt',
        examples: [
          "I doubt it.",
          "Without a doubt!",
          "I have my doubts."
        ],
        exampleTranslations: [
          "그럴 것 같지 않아.",
          "의심의 여지없이!",
          "의구심이 들어."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'consider',
        korean: '고려하다',
        pronunciation: 'kənˈsɪdər',
        examples: [
          "I'll consider it.",
          "Have you considered this?",
          "It's worth considering."
        ],
        exampleTranslations: [
          "고려해볼게.",
          "이걸 고려해봤어?",
          "고려해볼 만해."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'prefer',
        korean: '선호하다',
        pronunciation: 'prɪˈfɜːr',
        examples: [
          "I prefer coffee.",
          "Which do you prefer?",
          "I'd prefer not to."
        ],
        exampleTranslations: [
          "난 커피가 더 좋아.",
          "뭘 더 좋아해?",
          "안 하는 게 나을 것 같아."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'recommend',
        korean: '추천하다',
        pronunciation: 'ˌrekəˈmend',
        examples: [
          "I highly recommend it!",
          "What do you recommend?",
          "I wouldn't recommend that."
        ],
        exampleTranslations: [
          "강력 추천해!",
          "뭘 추천해?",
          "그건 추천 안 해."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'suggest',
        korean: '제안하다',
        pronunciation: 'səˈdʒest',
        examples: [
          "I suggest we leave now.",
          "Any suggestions?",
          "What are you suggesting?"
        ],
        exampleTranslations: [
          "지금 떠나는 게 어때.",
          "제안 있어?",
          "무슨 말이야?"
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'convince',
        korean: '설득하다',
        pronunciation: 'kənˈvɪns',
        examples: [
          "You convinced me!",
          "I'm not convinced.",
          "Let me convince you."
        ],
        exampleTranslations: [
          "설득됐어!",
          "확신이 안 서.",
          "내가 설득해볼게."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'point out',
        korean: '지적하다',
        pronunciation: 'pɔɪnt aʊt',
        examples: [
          "Let me point out something.",
          "Thanks for pointing that out.",
          "I should point out that..."
        ],
        exampleTranslations: [
          "뭔가 지적하고 싶은데.",
          "지적해줘서 고마워.",
          "이걸 지적해야겠는데..."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'fair enough',
        korean: '그럴 만하네, 이해해',
        pronunciation: 'fer ɪˈnʌf',
        examples: [
          "Fair enough.",
          "That's fair enough.",
          "Fair enough, I understand."
        ],
        exampleTranslations: [
          "그럴 만하네.",
          "충분히 이해해.",
          "알겠어, 이해해."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
      Word(
        english: 'make a point',
        korean: '요점을 말하다',
        pronunciation: 'meɪk ə pɔɪnt',
        examples: [
          "You make a good point.",
          "Let me make my point.",
          "That's a valid point."
        ],
        exampleTranslations: [
          "좋은 지적이야.",
          "내 요점을 말할게.",
          "타당한 지적이야."
        ],
        category: 'opinions',
        difficulty: 3,
      ),
    ];
  }
  
  static List<Word> _getBusinessWords() {
    return [
      Word(
        english: 'deadline',
        korean: '마감일',
        pronunciation: 'ˈdedlaɪn',
        examples: [
          "When's the deadline?",
          "We need to meet the deadline.",
          "The deadline is tomorrow."
        ],
        exampleTranslations: [
          "마감일이 언제야?",
          "마감일을 지켜야 해.",
          "마감일이 내일이야."
        ],
        category: 'business',
        difficulty: 2,
      ),
      Word(
        english: 'budget',
        korean: '예산',
        pronunciation: 'ˈbʌdʒɪt',
        examples: [
          "It's over budget.",
          "What's our budget?",
          "We're on a tight budget."
        ],
        exampleTranslations: [
          "예산 초과야.",
          "우리 예산이 얼마야?",
          "예산이 빠듯해."
        ],
        category: 'business',
        difficulty: 2,
      ),
      Word(
        english: 'schedule',
        korean: '일정',
        pronunciation: 'ˈskedʒuːl',
        examples: [
          "Let me check my schedule.",
          "Can we reschedule?",
          "My schedule is packed."
        ],
        exampleTranslations: [
          "일정 확인해볼게.",
          "일정 변경할 수 있을까?",
          "일정이 꽉 차있어."
        ],
        category: 'business',
        difficulty: 2,
      ),
      Word(
        english: 'meeting',
        korean: '회의',
        pronunciation: 'ˈmiːtɪŋ',
        examples: [
          "I have a meeting.",
          "Let's schedule a meeting.",
          "The meeting is cancelled."
        ],
        exampleTranslations: [
          "회의가 있어.",
          "회의 일정 잡자.",
          "회의가 취소됐어."
        ],
        category: 'business',
        difficulty: 1,
      ),
      Word(
        english: 'confirm',
        korean: '확인하다',
        pronunciation: 'kənˈfɜːrm',
        examples: [
          "Can you confirm?",
          "Just to confirm...",
          "I'll confirm by email."
        ],
        exampleTranslations: [
          "확인해줄 수 있어?",
          "확인차...",
          "이메일로 확인할게."
        ],
        category: 'business',
        difficulty: 2,
      ),
      Word(
        english: 'follow up',
        korean: '후속 조치를 하다',
        pronunciation: 'ˈfɑːloʊ ʌp',
        examples: [
          "I'll follow up on this.",
          "Did you follow up?",
          "Just following up."
        ],
        exampleTranslations: [
          "이것에 대해 후속 조치할게.",
          "후속 조치했어?",
          "그냥 확인차 연락드려요."
        ],
        category: 'business',
        difficulty: 3,
      ),
      Word(
        english: 'prioritize',
        korean: '우선순위를 정하다',
        pronunciation: 'praɪˈɔːrətaɪz',
        examples: [
          "We need to prioritize.",
          "Let's prioritize this.",
          "What's the priority?"
        ],
        exampleTranslations: [
          "우선순위를 정해야 해.",
          "이걸 우선순위로 하자.",
          "우선순위가 뭐야?"
        ],
        category: 'business',
        difficulty: 3,
      ),
      Word(
        english: 'delegate',
        korean: '위임하다',
        pronunciation: 'ˈdelɪɡeɪt',
        examples: [
          "I'll delegate this task.",
          "Can you delegate it?",
          "Learn to delegate."
        ],
        exampleTranslations: [
          "이 업무를 위임할게.",
          "위임할 수 있어?",
          "위임하는 법을 배워."
        ],
        category: 'business',
        difficulty: 4,
      ),
      Word(
        english: 'collaborate',
        korean: '협업하다',
        pronunciation: 'kəˈlæbəreɪt',
        examples: [
          "Let's collaborate on this.",
          "We should collaborate.",
          "I'd love to collaborate."
        ],
        exampleTranslations: [
          "이것에 대해 협업하자.",
          "우리 협업해야 해.",
          "협업하고 싶어."
        ],
        category: 'business',
        difficulty: 3,
      ),
      Word(
        english: 'implement',
        korean: '실행하다, 구현하다',
        pronunciation: 'ˈɪmplɪment',
        examples: [
          "Let's implement this.",
          "When will we implement it?",
          "It's been implemented."
        ],
        exampleTranslations: [
          "이걸 실행하자.",
          "언제 실행할 거야?",
          "실행됐어."
        ],
        category: 'business',
        difficulty: 3,
      ),
      Word(
        english: 'negotiate',
        korean: '협상하다',
        pronunciation: 'nɪˈɡoʊʃieɪt',
        examples: [
          "Let's negotiate.",
          "Can we negotiate the price?",
          "I'm good at negotiating."
        ],
        exampleTranslations: [
          "협상하자.",
          "가격 협상할 수 있을까?",
          "난 협상을 잘해."
        ],
        category: 'business',
        difficulty: 3,
      ),
      Word(
        english: 'postpone',
        korean: '연기하다',
        pronunciation: 'poʊstˈpoʊn',
        examples: [
          "Let's postpone it.",
          "Can we postpone the meeting?",
          "It's been postponed."
        ],
        exampleTranslations: [
          "연기하자.",
          "회의를 연기할 수 있을까?",
          "연기됐어."
        ],
        category: 'business',
        difficulty: 3,
      ),
    ];
  }
  
  static List<Word> _getTravelWords() {
    return [
      Word(
        english: 'check in',
        korean: '체크인하다',
        pronunciation: 'tʃek ɪn',
        examples: [
          "Where do I check in?",
          "I'd like to check in.",
          "Check-in is at 3 PM."
        ],
        exampleTranslations: [
          "어디서 체크인해요?",
          "체크인하고 싶어요.",
          "체크인은 오후 3시예요."
        ],
        category: 'travel',
        difficulty: 2,
      ),
      Word(
        english: 'check out',
        korean: '체크아웃하다',
        pronunciation: 'tʃek aʊt',
        examples: [
          "What time is check out?",
          "I'd like to check out.",
          "Late check out, please."
        ],
        exampleTranslations: [
          "체크아웃 시간이 언제예요?",
          "체크아웃하고 싶어요.",
          "늦은 체크아웃 부탁해요."
        ],
        category: 'travel',
        difficulty: 2,
      ),
      Word(
        english: 'boarding',
        korean: '탑승',
        pronunciation: 'ˈbɔːrdɪŋ',
        examples: [
          "When does boarding start?",
          "Now boarding.",
          "Where's the boarding gate?"
        ],
        exampleTranslations: [
          "탑승이 언제 시작해요?",
          "지금 탑승 중입니다.",
          "탑승구가 어디예요?"
        ],
        category: 'travel',
        difficulty: 2,
      ),
      Word(
        english: 'layover',
        korean: '경유, 환승',
        pronunciation: 'ˈleɪoʊvər',
        examples: [
          "I have a layover.",
          "How long is the layover?",
          "It's a direct flight, no layover."
        ],
        exampleTranslations: [
          "경유해요.",
          "경유 시간이 얼마나 돼요?",
          "직항이라 경유 없어요."
        ],
        category: 'travel',
        difficulty: 3,
      ),
      Word(
        english: 'luggage',
        korean: '짐, 수하물',
        pronunciation: 'ˈlʌɡɪdʒ',
        examples: [
          "Where's my luggage?",
          "I lost my luggage.",
          "Carry-on luggage only."
        ],
        exampleTranslations: [
          "내 짐이 어디 있어요?",
          "짐을 잃어버렸어요.",
          "기내 수하물만 가능해요."
        ],
        category: 'travel',
        difficulty: 2,
      ),
      Word(
        english: 'reservation',
        korean: '예약',
        pronunciation: 'ˌrezərˈveɪʃn',
        examples: [
          "I have a reservation.",
          "Can I make a reservation?",
          "Cancel my reservation."
        ],
        exampleTranslations: [
          "예약했어요.",
          "예약할 수 있나요?",
          "예약 취소해주세요."
        ],
        category: 'travel',
        difficulty: 2,
      ),
      Word(
        english: 'itinerary',
        korean: '여행 일정',
        pronunciation: 'aɪˈtɪnəreri',
        examples: [
          "What's our itinerary?",
          "I'll send you the itinerary.",
          "Let's change the itinerary."
        ],
        exampleTranslations: [
          "우리 일정이 어떻게 돼?",
          "일정표 보내줄게.",
          "일정을 바꾸자."
        ],
        category: 'travel',
        difficulty: 4,
      ),
      Word(
        english: 'customs',
        korean: '세관',
        pronunciation: 'ˈkʌstəmz',
        examples: [
          "Where's customs?",
          "Go through customs.",
          "Anything to declare?"
        ],
        exampleTranslations: [
          "세관이 어디예요?",
          "세관을 통과하세요.",
          "신고할 것 있나요?"
        ],
        category: 'travel',
        difficulty: 3,
      ),
      Word(
        english: 'destination',
        korean: '목적지',
        pronunciation: 'ˌdestɪˈneɪʃn',
        examples: [
          "What's your destination?",
          "We reached our destination.",
          "Final destination?"
        ],
        exampleTranslations: [
          "목적지가 어디예요?",
          "목적지에 도착했어.",
          "최종 목적지요?"
        ],
        category: 'travel',
        difficulty: 3,
      ),
      Word(
        english: 'sightseeing',
        korean: '관광',
        pronunciation: 'ˈsaɪtsiːɪŋ',
        examples: [
          "Let's go sightseeing!",
          "Any sightseeing recommendations?",
          "I love sightseeing."
        ],
        exampleTranslations: [
          "관광하러 가자!",
          "관광 추천 있어?",
          "관광하는 걸 좋아해."
        ],
        category: 'travel',
        difficulty: 2,
      ),
    ];
  }
  
  static List<Word> _getFoodWords() {
    return [
      Word(
        english: 'appetizer',
        korean: '애피타이저, 전채',
        pronunciation: 'ˈæpɪtaɪzər',
        examples: [
          "Let's get an appetizer.",
          "Any appetizer recommendations?",
          "Skip the appetizer."
        ],
        exampleTranslations: [
          "애피타이저 시키자.",
          "애피타이저 추천 있어?",
          "애피타이저는 건너뛰자."
        ],
        category: 'food',
        difficulty: 3,
      ),
      Word(
        english: 'order',
        korean: '주문하다',
        pronunciation: 'ˈɔːrdər',
        examples: [
          "Ready to order?",
          "Can I take your order?",
          "I'll order for us."
        ],
        exampleTranslations: [
          "주문할 준비 됐어?",
          "주문 받을까요?",
          "내가 주문할게."
        ],
        category: 'food',
        difficulty: 1,
      ),
      Word(
        english: 'split',
        korean: '나누다',
        pronunciation: 'splɪt',
        examples: [
          "Let's split the bill.",
          "Want to split this?",
          "We'll split it."
        ],
        exampleTranslations: [
          "계산서 나누자.",
          "이거 나눠 먹을래?",
          "나눠서 낼게요."
        ],
        category: 'food',
        difficulty: 2,
      ),
      Word(
        english: 'treat',
        korean: '대접하다, 한턱내다',
        pronunciation: 'triːt',
        examples: [
          "It's my treat!",
          "Let me treat you.",
          "Thanks for the treat!"
        ],
        exampleTranslations: [
          "내가 낼게!",
          "내가 대접할게.",
          "대접해줘서 고마워!"
        ],
        category: 'food',
        difficulty: 2,
      ),
      Word(
        english: 'craving',
        korean: '갈망, 먹고 싶은',
        pronunciation: 'ˈkreɪvɪŋ',
        examples: [
          "I'm craving pizza.",
          "What are you craving?",
          "I have a craving for chocolate."
        ],
        exampleTranslations: [
          "피자가 너무 먹고 싶어.",
          "뭐 먹고 싶어?",
          "초콜릿이 당겨."
        ],
        category: 'food',
        difficulty: 3,
      ),
      Word(
        english: 'takeout',
        korean: '포장, 테이크아웃',
        pronunciation: 'ˈteɪkaʊt',
        examples: [
          "Let's get takeout.",
          "For here or takeout?",
          "I ordered takeout."
        ],
        exampleTranslations: [
          "포장해서 먹자.",
          "여기서 드실 건가요, 포장인가요?",
          "포장 주문했어."
        ],
        category: 'food',
        difficulty: 2,
      ),
      Word(
        english: 'leftovers',
        korean: '남은 음식',
        pronunciation: 'ˈleftoʊvərz',
        examples: [
          "Save the leftovers.",
          "I'll eat the leftovers.",
          "Any leftovers?"
        ],
        exampleTranslations: [
          "남은 음식 보관해.",
          "남은 거 내가 먹을게.",
          "남은 거 있어?"
        ],
        category: 'food',
        difficulty: 3,
      ),
      Word(
        english: 'refill',
        korean: '리필',
        pronunciation: 'ˌriːˈfɪl',
        examples: [
          "Can I get a refill?",
          "Free refills!",
          "Need a refill?"
        ],
        exampleTranslations: [
          "리필 받을 수 있나요?",
          "무료 리필이에요!",
          "리필 필요해?"
        ],
        category: 'food',
        difficulty: 2,
      ),
      Word(
        english: 'tip',
        korean: '팁',
        pronunciation: 'tɪp',
        examples: [
          "How much should I tip?",
          "The tip is included.",
          "Don't forget to tip."
        ],
        exampleTranslations: [
          "팁을 얼마나 줘야 해?",
          "팁이 포함되어 있어요.",
          "팁 주는 거 잊지 마."
        ],
        category: 'food',
        difficulty: 2,
      ),
      Word(
        english: 'allergic',
        korean: '알레르기가 있는',
        pronunciation: 'əˈlɜːrdʒɪk',
        examples: [
          "I'm allergic to nuts.",
          "Are you allergic to anything?",
          "It contains allergens."
        ],
        exampleTranslations: [
          "견과류 알레르기가 있어요.",
          "알레르기 있는 거 있어?",
          "알레르기 유발 물질이 들어있어요."
        ],
        category: 'food',
        difficulty: 3,
      ),
    ];
  }
  
  static List<Word> _getSocialWords() {
    return [
      Word(
        english: 'catch up',
        korean: '근황을 나누다',
        pronunciation: 'kætʃ ʌp',
        examples: [
          "Let's catch up soon!",
          "We need to catch up.",
          "Great catching up!"
        ],
        exampleTranslations: [
          "조만간 만나서 얘기하자!",
          "우리 근황 얘기해야 해.",
          "오랜만에 만나서 좋았어!"
        ],
        category: 'social',
        difficulty: 3,
      ),
      Word(
        english: 'get together',
        korean: '모이다',
        pronunciation: 'ɡet təˈɡeðər',
        examples: [
          "Let's get together!",
          "When can we get together?",
          "A family get-together."
        ],
        exampleTranslations: [
          "모이자!",
          "언제 모일 수 있어?",
          "가족 모임."
        ],
        category: 'social',
        difficulty: 2,
      ),
      Word(
        english: 'keep in touch',
        korean: '연락하고 지내다',
        pronunciation: 'kiːp ɪn tʌtʃ',
        examples: [
          "Let's keep in touch!",
          "We should keep in touch.",
          "Keep in touch, okay?"
        ],
        exampleTranslations: [
          "연락하고 지내자!",
          "우리 연락하고 지내야 해.",
          "연락하고 지내, 알았지?"
        ],
        category: 'social',
        difficulty: 3,
      ),
      Word(
        english: 'make plans',
        korean: '계획을 세우다',
        pronunciation: 'meɪk plænz',
        examples: [
          "Let's make plans!",
          "Did you make plans?",
          "We should make plans."
        ],
        exampleTranslations: [
          "계획 세우자!",
          "계획 세웠어?",
          "우리 계획 세워야 해."
        ],
        category: 'social',
        difficulty: 2,
      ),
      Word(
        english: 'show up',
        korean: '나타나다',
        pronunciation: 'ʃoʊ ʌp',
        examples: [
          "Thanks for showing up!",
          "He didn't show up.",
          "Will you show up?"
        ],
        exampleTranslations: [
          "와줘서 고마워!",
          "그가 안 나타났어.",
          "올 거야?"
        ],
        category: 'social',
        difficulty: 2,
      ),
      Word(
        english: 'come over',
        korean: '(집에) 놀러 오다',
        pronunciation: 'kʌm ˈoʊvər',
        examples: [
          "Want to come over?",
          "I'll come over later.",
          "Come over anytime!"
        ],
        exampleTranslations: [
          "우리 집에 올래?",
          "나중에 놀러 갈게.",
          "언제든 놀러 와!"
        ],
        category: 'social',
        difficulty: 2,
      ),
      Word(
        english: 'drop by',
        korean: '들르다',
        pronunciation: 'drɑːp baɪ',
        examples: [
          "I'll drop by later.",
          "Can you drop by?",
          "Just dropping by!"
        ],
        exampleTranslations: [
          "나중에 들를게.",
          "들를 수 있어?",
          "그냥 들렀어!"
        ],
        category: 'social',
        difficulty: 3,
      ),
      Word(
        english: 'reach out',
        korean: '연락하다',
        pronunciation: 'riːtʃ aʊt',
        examples: [
          "Feel free to reach out!",
          "I'll reach out to you.",
          "Thanks for reaching out."
        ],
        exampleTranslations: [
          "편하게 연락해!",
          "내가 연락할게.",
          "연락해줘서 고마워."
        ],
        category: 'social',
        difficulty: 3,
      ),
      Word(
        english: 'get along',
        korean: '잘 지내다, 사이가 좋다',
        pronunciation: 'ɡet əˈlɔːŋ',
        examples: [
          "We get along well.",
          "Do you get along?",
          "I don't get along with him."
        ],
        exampleTranslations: [
          "우리 사이가 좋아.",
          "너희 잘 지내?",
          "그와 사이가 안 좋아."
        ],
        category: 'social',
        difficulty: 3,
      ),
      Word(
        english: 'break up',
        korean: '헤어지다',
        pronunciation: 'breɪk ʌp',
        examples: [
          "We broke up.",
          "They're breaking up.",
          "Don't break up!"
        ],
        exampleTranslations: [
          "우리 헤어졌어.",
          "그들이 헤어지고 있어.",
          "헤어지지 마!"
        ],
        category: 'social',
        difficulty: 2,
      ),
    ];
  }
  
  static List<Word> _getTimeWords() {
    return [
      Word(
        english: 'running late',
        korean: '늦고 있다',
        pronunciation: 'ˈrʌnɪŋ leɪt',
        examples: [
          "I'm running late!",
          "Sorry, running a bit late.",
          "Are you running late?"
        ],
        exampleTranslations: [
          "늦고 있어!",
          "미안, 좀 늦고 있어.",
          "늦고 있어?"
        ],
        category: 'time',
        difficulty: 2,
      ),
      Word(
        english: 'on time',
        korean: '정시에',
        pronunciation: 'ɑːn taɪm',
        examples: [
          "I'll be on time.",
          "Please be on time.",
          "The train is on time."
        ],
        exampleTranslations: [
          "정시에 도착할게.",
          "정시에 와주세요.",
          "기차가 정시에 와요."
        ],
        category: 'time',
        difficulty: 1,
      ),
      Word(
        english: 'ahead of time',
        korean: '미리, 일찍',
        pronunciation: 'əˈhed əv taɪm',
        examples: [
          "Let's arrive ahead of time.",
          "I finished ahead of time.",
          "Plan ahead of time."
        ],
        exampleTranslations: [
          "일찍 도착하자.",
          "일찍 끝냈어.",
          "미리 계획해."
        ],
        category: 'time',
        difficulty: 3,
      ),
      Word(
        english: 'last minute',
        korean: '막판에',
        pronunciation: 'læst ˈmɪnɪt',
        examples: [
          "It's a last-minute change.",
          "Don't wait until the last minute.",
          "Last-minute plans."
        ],
        exampleTranslations: [
          "막판에 변경된 거야.",
          "막판까지 기다리지 마.",
          "급하게 세운 계획."
        ],
        category: 'time',
        difficulty: 3,
      ),
      Word(
        english: 'take your time',
        korean: '천천히 해',
        pronunciation: 'teɪk jʊr taɪm',
        examples: [
          "Take your time!",
          "No rush, take your time.",
          "I'll take my time."
        ],
        exampleTranslations: [
          "천천히 해!",
          "서두르지 마, 천천히 해.",
          "천천히 할게."
        ],
        category: 'time',
        difficulty: 2,
      ),
      Word(
        english: 'from now on',
        korean: '지금부터',
        pronunciation: 'frʌm naʊ ɑːn',
        examples: [
          "From now on, I'll be careful.",
          "Let's do this from now on.",
          "Things will change from now on."
        ],
        exampleTranslations: [
          "지금부터 조심할게.",
          "지금부터 이렇게 하자.",
          "지금부터 달라질 거야."
        ],
        category: 'time',
        difficulty: 2,
      ),
      Word(
        english: 'in the meantime',
        korean: '그 동안에',
        pronunciation: 'ɪn ðə ˈmiːntaɪm',
        examples: [
          "In the meantime, let's wait.",
          "What should I do in the meantime?",
          "In the meantime, stay here."
        ],
        exampleTranslations: [
          "그 동안 기다리자.",
          "그 동안 뭘 해야 해?",
          "그 동안 여기 있어."
        ],
        category: 'time',
        difficulty: 3,
      ),
      Word(
        english: 'right away',
        korean: '바로, 즉시',
        pronunciation: 'raɪt əˈweɪ',
        examples: [
          "I'll do it right away!",
          "Come here right away.",
          "We need to leave right away."
        ],
        exampleTranslations: [
          "바로 할게!",
          "지금 바로 와.",
          "우리 지금 바로 떠나야 해."
        ],
        category: 'time',
        difficulty: 2,
      ),
      Word(
        english: 'sooner or later',
        korean: '조만간',
        pronunciation: 'ˈsuːnər ɔːr ˈleɪtər',
        examples: [
          "It'll happen sooner or later.",
          "Sooner or later, you'll see.",
          "We'll meet sooner or later."
        ],
        exampleTranslations: [
          "조만간 일어날 거야.",
          "조만간 알게 될 거야.",
          "조만간 만날 거야."
        ],
        category: 'time',
        difficulty: 3,
      ),
      Word(
        english: 'time flies',
        korean: '시간이 빨리 간다',
        pronunciation: 'taɪm flaɪz',
        examples: [
          "Time flies!",
          "Time flies when you're having fun.",
          "Can't believe how time flies."
        ],
        exampleTranslations: [
          "시간 빠르다!",
          "즐거우면 시간이 빨리 가.",
          "시간이 이렇게 빨리 가다니."
        ],
        category: 'time',
        difficulty: 2,
      ),
    ];
  }
}