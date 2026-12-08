Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704906;
	b=kyxBBVgkt1Ba0Q8t1C77xIVwNgRI5sQaWO7BjYUluENNJQerVr/pzlR4F16JnqO+PtK8
	 fa1eYyIIuf1AlhpAMeVK78PCd2WHi6cce2hx3DyLE7pF86UXWr/dAiN6F3Gs8o10hGx6G
	 GrWaLv9zi/Pomb3gUoK67Y38EWlfiWMNIq3fmp0kMFL7lyr2ncagwiYUeNnn9/JfflZbJ
	 JtYXrFNJPsxgHKYwnPkG+0Vk4DXA0jdVwKN/Rd2L5d9KqdLaKvMruyJR8Z5OyAEmRSUkR
	 PO4ZBw0HimWuaBhW+bWOQUZkFgHeQBXdyv9rTkmoBd/ODQ1qlz4R1xVNLoWoztKVQBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
	b=bGXZkdyhKt0mCkkzi957r58KfR1+6IAsgNHh8cy0xmNs5l9/L6EErhmWkyqRfXDyVQ34
	 xamLQQMdoEWzxi7l9gY4Bm0t1GwLo62MpoJdO7fNvE9sIHHB+dJ7UWUWNb7Uv2E8+1pbX
	 +CSWFhC1Jt+xIeKDwal+xXy6z6iZEbCgD7Sao/JhivbUUZjqlTIMSQWABMWLtv/1Ql4fR
	 kyJwZ0xKWX1ualmgzOxYLRXZ5pjGGuCyv26xjJrGKLlpBVtVq4k/9nyW9kZri5q9yJR0u
	 dtUi99DIM6PwORlXgeqc3vMzpScrpynW6UO8Ulzi348q291jZ7XlAULiQzHoVrJ9eig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ONCd639d;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA777606A31D
	for <workflows@vger.kernel.org>; Tue,  8 Dec 2026 04:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA777606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ONCd639d
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b5981c4834so36740747b3.2
        for <workflows@vger.kernel.org>; Mon, 07 Dec 2026 20:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704905; x=1797309705; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
        b=ONCd639d15fF2CHfBnUxzfwBzhlSJtRp07ImuGO4jGvRRWzHrh+12phvLTluAkYqJ7
         U/wPh+zCJnSSSur/ysCXThoSUpuONrtxNFSQNyWek1AQoDo7XHdtdKlFFcYl3jUTebKz
         Q7K0oI3kqaIby3qAHNarfzzocMzkCKDXK3Bk8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704905; x=1797309705;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=e4Jt+Vzlq+UI4WSxf/0YucuLP5J864+8+KaX0CUkUlA=;
        b=1874sfQPjEEFCt4mcOCE1GDwitMd0rrgRQG8dc5eoQ9sySqpCcBi5lYzCEIDtXDkVN
         dzdfLHFl46J2xuYZF+VUIa6lNfCFxkw6ips8EcFdmoiG9EYnRdp5Pmr860hnOBhKwtSy
         wijhuBZCQLkvMsbRefUnHe70cm95pHHCznY6XRCQYI/kHCgBkCPVqxXb/N3vQpuvhIWi
         ap0UHraaQ80ICxPHj4JuLv0NIJX04NTUDVCH/eZ/LAfbRg/G0Km4jTzKdtgb1gutQfSn
         BzMbe0HqUd/xxdXdJ4zL7qFkcinbldU1sdoGoj4Q2q46TMc6L+qh50c0e8nYbPnbuXY/
         7nQw==
X-Forwarded-Encrypted: i=1; AL+hErG75XqUIFUSTqzuQxqCDkEIA+jzoSShBZzcVU6wx3K+q6Ho9eBehdXYZdUhfsluph9sQLYaGwbeqZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvPOYtSCxubTDawdULS56XDrGG2W2vUqYG9iv644xVK4faymL/
	3HmOBAXmO9up+XGPBnGoV9kLq9rxxQHK45mCMvvQEODuvPrcAAxe+eSZTjOl2c38VxE=
X-Gm-Gg: AZFdTZf3T6y1HlcltVm0sPPf1nKm5o1732WZqos29LdMVe26munzheaG4+28zf3Et6m
	zBr8vG3W33ilKVpkylp2WzKPVFCk73ln94a2hrpAc3rqGFkn302bOEmtt1Jtqx2EpUBvxQDAjvq
	Kgr3+UiWK64pnALk4e0K3MjT8u0Ylj289UgX7Abq8Mh9K06PinnAoY2KgHGCR1lWRAClVJZ01Ys
	j7Jgtxuvvh6VvgNqJUH5KJZSl/kXQ8Ci3dUHGjJJtY+EG5OT4dz5htrM9mjEXKK/1+JQXPZjylg
	b8qddDowHcCfSwoEMiGABPGGLJ6o5X81hp7HtP1W3HGNmv60joxerOrllFKt/YfWReAs8jpSlgu
	GnP4vRfWSc0y4FVJ3q2OGoLLNkb2ihGwTNnSF4a+7UbsX3hlkG4Zl9yRW3hx9sEyJIqRq9vgKE3
	/MzOD22cuo5qmakqZSX954Rto3rYG8i5qencw2t2p46w9wwwT8Oi2lUwbfsEhTKntDuzxjb+5Ni
	g5j50EnuEqrqRHeN3OHPbwpfy9oQJuYhc/lNJXYiX9Ig4vIHbbHnvzz5fOmuBy+zuS12/C26ZoI
	3HTJtwvCcFrZiUGZbi4vHtDWHykHy2wbaBMV08K95NHHog+wtlbw40IwJWiJKhQglJL1Faij+p/
	VKDd0MXM8zQS99+eaqVzSIH5U9LTcPw7ynns/mcvGu+sLA/92/6l+dfAOEU5IMugEobxcwOmykC
	OxfjD7f9wE0SCw/N7LjoslKprEjPQspxi1ntJqU5c8wQsZCGdQmahC1offGC4A2nqSUKi6CeDhR
	+zpbYHlt6OBBL7qpnvXM7c=
X-Received: by 2002:a05:690e:4790:10b0:67d:af72:dc1a with SMTP id 956f58d0204a3-67f72441a42mr3290915d50.80.1796704904621;
        Mon, 07 Dec 2026 20:41:44 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd04b79sm5777413d50.10.2026.12.07.20.41.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:43 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:40 -0800
Message-ID: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 0/2] docs: coding-assistants: Tell assistants to search the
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
buries the actual change in the diff. The rendered page doesn't change. If
you don't like this for some reason, let me know and I can drop this patch.

Patch 2 is the real patch to tell the assistant to check for prior art.

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 27 ++++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

