Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797580016;
	b=BanDB/L7mp3I5VHGvrQ1dVAKmi7lc0T1PEE4/47l55dY8V3CItRYvH/3JVf9XCVzdjZb
	 v4FVqaqMM2pitP0K3bXIH/Hv4CnklCQKywAhKf7FgJscSg4bklH5wx513oFcmzeN7caCa
	 qJyKvK35i35WmyPvZJYcVV7A6yVg5YHLkbSnKk3ZJPXRtk7Jv6AvAK7Salxn99/IbljCW
	 yeEQzruETVzEA+gbrJuJI0lntveHY0xVJapvm+0NlvR+Vtuu6mmvjoG/1APxmVVM6f9mu
	 2cnAEr8b96PdMtSPICtLG5aGJTF2HYyjwyGAGq13tJn/hRqodIP2Ub70l1yfdWFSFPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
	b=Ik8EMIFnrr+LoFK58QVfgVNCR8uZFwHYXE0cmDAxF6dueWHEHeE2qPd+KKE0ksBkyJEc
	 sdwq5ET/VV64PBQPl4Lj0VK3WJTmVUDu4nMIYF7NxnQJeiFiz61njYlaOY1gzhnQOgoL9
	 XV52qo/8q/lp+WgBSQars4FeA5Ei0uLkEz2bNPR92UpxMm0/mINAFdjnQWYMRZtOdLtuF
	 40FLYmLAgq+w27P7fcbmbFqpQyPjHJPpJzVAKkjAXV7d12AT6fzJfd6yKdCrlHSUG9ioS
	 DGAcpvJ7/m94Im36y0+yOW36Qj6z/m8q7nrJDrOyE7eRatD7AHvsvWwGtWp4m77yhSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="ghEIz/bv";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA7C606A333
	for <workflows@vger.kernel.org>; Fri, 18 Dec 2026 07:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA7C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ghEIz/bv
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b589050416so2293854c88.0
        for <workflows@vger.kernel.org>; Thu, 17 Dec 2026 23:46:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797580015; cv=none;
        d=google.com; s=arc-20260327;
        b=cKYAVeuTUbqQBHKIC9VFPa9IVTJ5EWzwPADeYwA212dSc6pRCz0WF0yAuRbeTH5M75
         85RNWroFuz6qW7HIKXMuXw27TkJcS1nFoTkTt+MzmIzLRxZAkeLfC7sUo95mb4Nvny3w
         uW6LHCjF42tbdLBFBGGQPiHKOMWKiKSQyrZ7NoO+7hOFrCDYTMOFnTukvX5cAVS4PvFz
         /xSenXDtyhzeOyygkBr6IHS6I/niBKLu7yegQqsPOkQ93dQTU9qLoXaj8VbzEcnwehMI
         xVFOC8AKO7paXaamyBmxmBpLfR0AfykfbBxS2cCXhkkUA0S6/xy79RJmAiZyCuUoFUjl
         Mbhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
        fh=VHkDkevAoWMbcLPsrL4+WqoqY+tyLbiRA6Zdvw8Pj5I=;
        b=L7igxau8OC9nH+VgEyGRV3IF6cwTHOp9yq3jbRlZfqle6i/kRzwervr/uxTFwy89sJ
         7RaSAWTfBKRcaV5W7JWDMytol7PQ67RFGlua6PyYvtdeRuTpjryFFVVy1UE8WsrgOqVh
         m0udt8hhH2YlMjuZ9HV4tdrnSwNuiVaSGcf7CAiJKud82dXLK9jZCaViai0vLwt3xGOU
         6AFFOy1Un/s9k6p+6SQtoWWJu28lK7jF2AfTUu/WFYs6gD+oOT3TD62YNFNk6ElRm3Fp
         J0BijY+M5dNEnBM4MZDGyNFeZYrAgme8kCFCeQ19oxCMSch1DDrOldVu6e2rezJzlFaz
         T15Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797580015; x=1798184815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
        b=ghEIz/bv888wvC70EHT+1Jbd3wnv3CIeMew+0pWFXEj0RsWoyxt95wLulJfJO76W5S
         re2hVx3CGaI8Kcc+ls4i1pbJcn83gXcwwxPmr4y2dxepz6xJgrYQKjW1d3KynekDWBl4
         llNz8F4qkGEbycc79ZZ1hmLzZyh6qZFXboYRhs+tAefVn8m6m8vP2UZhcvRXw89/v9/G
         F9enGGlPzoLAK/DOdahpGHykG5YidnsGxAa2dyUXx6WkYStpDgn4lGiknc4Wvuht22kX
         wcDTW8HTrlicQ8IAVM8nm2YFqNvyDjlx4Z1DN1jbm/WchGZnJAFmOT3QH/hDyzycyO/w
         q4hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580015; x=1798184815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+WSG9REBRipMPECDuwbsxcgiH/AlR+LcE6pK5XYvHlQ=;
        b=wGEWFX6MLz1Oeu1GXxFkMcZvY+okib0wQrMpq621Uw9IO8WYle8vJwuJmN5vdZzHhU
         XugJUs1UHW8/WuUJVvwIfH1evYU8GtU3wkXOqRPnAPrt56oHZB8aSr4IeOWnNNOVqXgx
         sgpDRLM8pcAjYepAfIaQTH5xbJl1Dcs3207m1V7EazbB9WcXqNRVN14EZ78Lv8xEaP4w
         Ejs8+1If4iZeW3KwB+KVBKLDhNiy05SRh8VtTm0KCsqeT46I2J9vL90F80UFZoQhvhfE
         uY9/XiiCvEgoRasSh3P9CqS7jE4C1BPFuyDkyMXT8HS3R8aETCB/sTMWsPCuUpkeEhro
         ZrxQ==
X-Forwarded-Encrypted: i=1; AL+hErFl/FaStZLHmPJuL6u5WSAgKAJWVPQYLA0S/EUgH6rQfaeB2KJD3A+Absj9T7NXZzfYXjQX4TE7TXU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMoFs8AJg8Haigh8qbRH+VMb/ijfuafs+QqMp9QWd9W12kGqUc
	IGBgqZVlvnHll+KGcok41OXdC+BS457MxKT6k8wluvrplX7x+Bn/SCldTTOT09SXNWciNPOpn/9
	UdUwQyAkk3B+WM/hEVgiCZVqGqfn5xa8JrVWOmmcO
X-Gm-Gg: AZFdTZfELeslkzKSpri1NRFL/AsTTuOAi2c3+2Uuf8ydlaL27KXZhPKLaeqzggxYeHe
	MLzSVdtYrX893mVVbdRWDteq4yWmfTSgR/pean7YIXsFJmIPfdisyRMXN5tak/dtx7pW94iL13c
	izxJNq2djpOg39WYfrFSRCdnuV0WHx7smBQOOjwwOLvjMsIMXK0YP2saLqERTuTShy7wlFX8woz
	84QBVjZCMjsZrDtkYDDnxyaTJ0oZ83R9dE1q4H1iy+sNRmYwUTCdIHm9KbC35bMZwfUUYJV/BEh
	fyEB/6kNhZ8WHTqqeXy3zUmw2E0SoVbDBopSO80odteDaAm+NY+ZNWmUYUqTsSPT3FKraRvFk1u
	5+zkGHKx/Baanr8CBQQ+U6g51pUKTUYMxC/UMUG9Av3/pBCzMfN2Kd7QpiRAv5qD+jCmoDSL0nv
	9MDk2K7IF2RSXG/0g1i5N/qzl+JJcVVtmurA==
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id
 a92af1059eb24-1bc0a8e448dmr4300377c88.17.1797580013569; Thu, 17 Dec 2026
 23:46:53 -0800 (PST)
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218040430.20125-1-suryasuresh9876543@gmail.com>
In-Reply-To: <20261218040430.20125-1-suryasuresh9876543@gmail.com>
From: Alexander Potapenko <glider@google.com>
Date: Fri, 18 Dec 2026 08:46:16 +0100
X-Gm-Features: Aa3M54paQE0v3BAS8y0GBX8BCCVkvPeQjULvrosRTfZgmqE8xDWX64rwV6j2N0w
Message-ID: <CAG_fn=VNYfEWom+k3uiLDryExE63LoyWqPUg+rBFPESwD5cg2g@mail.gmail.com>
Subject: Re: [PATCH] docs: kcov: fix typo in kcov.rst
To: Surya K S <suryasuresh9876543@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, kasan-dev@googlegroups.com, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 5:05=E2=80=AFAM Surya K S <suryasuresh9876543@gmail=
.com> wrote:
>
> Fix typo where remote coverage is misspelled as remove coverage
>
> Signed-off-by: Surya K S <suryasuresh9876543@gmail.com>
Reviewed-by: Alexander Potapenko <glider@google.com>
