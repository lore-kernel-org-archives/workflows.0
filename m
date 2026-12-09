Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840004;
	b=thZ4h2W746m7puKBa2PAy+NFqH5C0qygtaQxNfjGAFdn+dtCJYfrBI1eQdktsZfLyn5r
	 w5P0cJmapm/FlhLa8S8BCl0NbOyeLXcXHopgBiNbb4ZTQBq14l5/wRVXaWeWyJ6VhYq9B
	 HDJFkXnnzphqXKnCvJDiFlRNWCZ7ieJjlK4l5jj0s/HG9CZFcgnHB7CMd+tIHwt+Dj4lY
	 rQGF1cCSwJ2bEf7fKhVCU1/Bm5Q5609USAqTb1jScaCoXR1KXEOFPSHVs80Zdond8nqXq
	 nCDK9Z6jnmZvfECmJgkcM3EG5exN+8JRQYL/DM+SMZQiqY1B6hmjdGiubs2iAT0gGQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
	b=sc32Nuh3VNBGzv6xMgnV4b7zdrUGyJa6jwtCM0IiCD4IWJ+vOCqaQ2YJwUL7RdIRR27b
	 6x4UHj+YaHK8gHteTvx+WUjXokFqM68qKtWQHYpO3LFE+peptE5mYRaW3fFU/7nQRWUZt
	 PTEJW2EDbe4WROTGdxAbjm1eiMC2GW1ZtFVYd9Ws0UnmNRRXToBQlh2jAcrf4eM/OQ7s8
	 ZlcNVo3gIomNHAL9QRHyced6WztvscLWK85oH5GegzU2SESc/EvUsYnwOzJG2R7TCpHyf
	 Pr7osX1M/iDSIXDZidjQZsEc5/knzXfnkmJsRMJYESBYwb3hVfjKHUn/AADCPf+g+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="vfCzI6/d";
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6529606A31D
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 18:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6529606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vfCzI6/d
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e04eda5aso10284687b3.1
        for <workflows@vger.kernel.org>; Wed, 09 Dec 2026 10:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840003; x=1797444803; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
        b=vfCzI6/dS1foXXSuirL+bRjFZhJi/CWbeBOR8wjqCuv4pt8SLRd8sdyWaq68fIL5cP
         dk5C0iDs0d1R1CO+wpR7ffhDQQIHtLWITS82DTm3JRu23UWKfn2EHpyekuah0cEIe3mu
         55vtA7qDxUZpSGRx7Ig2G2/zNrnKvdE88plqw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840003; x=1797444803;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/tGETDF2QU7rQV7SPkOmuh9hympKKaMSqJNU/0UD8Lo=;
        b=cxHudVqB1asykGPmqzAfGtq0wyFSf6RiWk8us21PEQyD1NaUM6jacomtDUxPAhscrI
         c6XSREEJbjBpOHHSGWpdp6xsRQ5TAJ74BAJ4H49Nv8XdEQVmqGTgb0FTGK+4ZJ0FMVrK
         bzX99XuhinFevnl29dUiDZdkWFkQect+G0bkVEuAAZKXBOwYPwardlgs7UUID2XeN+sE
         cIddZ7I6OfzsEcA8lqSILcUAVXDiWl6W5zhm0Mui4ZBna0shtAq9Pywv++h3yqBErhlu
         gNTKcfenm9tHffdAdc1XOPctZvpPrxG7F9FxFCmQXou+vtU2HQwjnTPtGR/hk46teUS0
         AWuA==
X-Forwarded-Encrypted: i=1; AL+hErFRXqgev0s8E6LvqTYJz7AwTmShDlp79ZEvi+93IoLhwZHyPSZqrkuqgek4HVOZBFhzgzT5k2O7iLA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/t3TDTPvM8JFDsZRMVpE9CFP0Q6Px8/LGZLSrSquE7d6i+GYcP
	yCcdGxF4yGLfARj/NAJ3rX+BnGMGkcWp+/UqmlVCvVeMaPpid6xsCTPFmGbXNTRkrc0=
X-Gm-Gg: AZFdTZcqEj4RzLLmD0M+bY973dgVBhmwGuVvw5rxCJPfXEEuHNjOTckRs1nbV7Cd/VZ
	H7aiz0yDRpoHt/YFutRRQsst4RRNyoD+o1TuAqHfhKPtygAKsc21c/WiAGjVglld/xoxshmHecy
	1nYUoxWwk7dqIV9GxVkUjSpe63YLVhyYoUveZWbhAk/yHUQ/ohBC1/SXJ7EPKFmQ3rhL1cQu+JO
	OHkrl1XWkur+zVpn67hQJrPkd/qxDKOPzA0G9wo/M8j1lUYXOWJUWPAtDc9Ooca67mvBJjKuN5G
	b4p4bKTvxIl7fogrxNbO4JCBL93PTmLMaP1IBqIyKz/8h0lowK3Aiq7ArdG3r+CCxp5gO7RJfiD
	my7VDwZy1TPHNc/EjJ5iCtQVdDfBCF7CvuvwAuvYbhnLzR5MAVkk5fJ2JIb0pw9qSX+oa2NOgQ8
	E6vs9iSihu/pyWjQPJQK6pkqD8geilJ+eKd1ph1twmZlQIk8Xtth4XVdGOoXaSxk8TrYaHRf/a1
	ziqKYGlxLch9uzXBr5Bzk+uwxguvZToTOEo6VApdpxVswvnWhDinBdah0yv6s2c0CrHNUkjbsK4
	TW3rzCGFIRv3y/GgeoFhYrO1HHnMLPZLJN7DNF4bMSH4eoGgbxC3t2pqie/ebYu/AokoN9075bG
	LOGTPM81prs/czA8PZXYNto4S9Di1BbTmw3AzL+9LsWwQ9XA+XkYchp2HRv9IoyEkRQ+CHrCGTi
	WddgiSS01h5bk1HH3+rYPElucXvKPvtxehp5kRRTbEOo7FHfKnXxgj4Vg6VgstaD9BsF+GfKuDZ
	1VbSE4IYbH0hP914gE=
X-Received: by 2002:a05:690c:a412:10b0:8b5:f570:28a with SMTP id 00721157ae682-8b735a8b025mr14789867b3.39.1796840002774;
        Wed, 09 Dec 2026 10:13:22 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736668ce6sm13172957b3.12.2026.12.09.10.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:21 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:20 -0500
Message-ID: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 0/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

coding-assistants.rst currently does not tell an assistant to check whether
a fix has already been posted, and thus an assistant that follows it can
end up writing a fix that is already on the list. That happened recently
with a sched_ext fix, which was applied and then had to be promptly backed
out [0].

Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
Without it, adding a step means renumbering every step after it, which
buries the actual change in the diff. The rendered page doesn't change.

Patch 2 is the real patch to tell the assistant to check for prior art.

v3:
- Only stop when a fix is already pending or merged. If only a report
  turns up, read its thread and carry on unless someone there is already
  working on a fix. Link any earlier report or fix in the final response
  (Andrea).
- Add Konstantin's Reviewed-by to patch 2.

v2: https://lore.kernel.org/r/cover.1796791543.git.chris@chrisdown.name
- Use curl against lore.kernel.org instead of lei, which is unlikely to be
  installed, and document the useful search prefixes (Konstantin).
- Use b4 mbox --minimize to keep the thread small in the model's context,
  with a curl fallback if b4 is missing (Konstantin).
- Fix a typo in the patch 1 commit message.
- Carry Lorenzo's Reviewed-by on both patches.

v1: https://lore.kernel.org/r/cover.1796704776.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 53 +++++++++++++++++----
 1 file changed, 44 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

