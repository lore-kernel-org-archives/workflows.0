Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704910;
	b=fqQf3yPAuhxq8jthE9r7+E+eABMIf2FQHj4Dk/grnIO05Td5z2PH9H221B+LXZNFzEZL
	 XKgKfJcXjI5EjVRwBgJVTGhYxPvdY/n+vngh10B7ue/UW84eu+cOFzn5dfLFMLCvgYmFL
	 zhulb5oCJMt0hUmUfZnxHviKy+idlr2n7BjyG7ZmUp9RKr9CoZfGfw3H/1S4v+kH2g0Pe
	 4uKSZ1344FGly/bwVjMRpxMy36K4QdZwVF6okxxFyWtAXwNISI9AF7lQT4VQjOaRNphn5
	 +cEurdn50g0+yDW2Q1yL9v/RjKz2QV6K0ysNVK3iEJ0gCRwnClkA/NnzoptSU9GPY9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
	b=IYFFn6MoTWLvtQs44abSVIUUn4DmTKqB0e5YTdvkcuCHjM4ttdWCD2JyhAHj9h/lkbeL
	 axA1zmk5Zw++tiC1KECKl4Mx/v+LYkadfEcQNpO/fU5HG6/9VjE1q+gCJINJNMZX3bxYg
	 Ny96zNW/MUMJ9YVdqQD6YuNoyxHlD7sJLYUTuNSmZayJcGncXmSnA115KVOU4BpJCHKEi
	 03waYkUINI7SvWLtM6N8CD/CbRIpeYktMqSNdtvnYLoTtMHymwAGF32DFDzjOC0Rsh19x
	 9LOUzvEatuvnUcHqMsPQB7G6zXEabr/bJdy/Yfjd9nhYGjHwI52igaBw9c3Fls4NPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkf6CWMR;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5FC606A33B
	for <workflows@vger.kernel.org>; Tue,  8 Dec 2026 04:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5FC606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bkf6CWMR
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b51389f58cso43401297b3.3
        for <workflows@vger.kernel.org>; Mon, 07 Dec 2026 20:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704909; x=1797309709; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
        b=bkf6CWMRojzepU6nUnBhwhxIrWYHhzR9A7CHu+GeOXF1y9dEJcmptRbRJPZhVOadil
         SOsOz6Shdp0nbV90JpWb28afqoTeUmVh3i3yQHdMJaTQ6RDwGkpAbC0u+G+91zkgTvY1
         JCToO/ayXHUH54zSvMHQZ9jaUN7T2IQa4wnXo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704909; x=1797309709;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1PuDVV5QDmeYs4RZpzuaXdaaIOekqR7Iutq+BF87Rz0=;
        b=cViFk2emWlxeXRZIUXxiZn/uQxLMYcLmn6I25OSb/oo0De5ma50FeVgmxlqmfBYZEN
         e9r42DojORYNz+QLp/0BfufjwTczUoCD7mWwaoOtITsP1zLPUfex8IZeHpYwWc/PmLhs
         ISKAO03Gz/HO9E0EwRFuvKvTdLz0yqTQyGRgVvKeca2N20iG/aPQwnQqKJdpkR0pGEGu
         bA1eHGEOldJZPp7deXbK3MwohEop0V1T5b9sAdTrP4b486NUxk98JJsyz9CwpnJwsv0z
         WF2lQml4+LE/Kwh1Dmo3JX/6rikZqohkp7cmZkabIqRTOzI9EbEWEz6AX+jRTFnTLLyY
         CWZg==
X-Forwarded-Encrypted: i=1; AL+hErGxtJOanTs/t/R9Q/ZkQ/ClURQPpgv4IlE5k4ZbGZfd7Jz+YMJ75ieFq1d3+Olw4xtS6MuKEdy1H68=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCx91jzjXtzAXSufXJXb6UULCJ3Hptz7Q8M46Fbn1PAbiO9MR8
	om0dyChb97E48Iy6S9tr0no66X8dMKZmCwU3RnxibyPcSU0GUkkOd2h0pUgwl5kj8S8=
X-Gm-Gg: AZFdTZdJLGZczkjJFg1ySTcYUI1exumR/sRjTlhKK7X4HVLhweI09x66AdcxAdmp/5p
	fsWTqduJxQt4QKTremQp41oPkzzhz9Wu6LDE0saEo0/AGWIQKJpPYPy/ZrJOhTsAvu7xYqtOHzy
	aC6Fv3m+qzsYz9L6ba9LM4RcZmmYX5VuLx5Un3cQha86Ua/PXSHFskejpL6RVdOGAFX2WE/g0Os
	0leZzvuUpqj/UzbFPMnTnPVLNv6leynLAVnh5+k/JNCO2nWSqpVUWuwiw79B/mAyn4Wv91caflS
	ZYM+aamlUkzWPkXcVDNBp/G/HROdGG6u1yWF0CUmybM6J/e7fjaoEKsr6SUlTaQxfZVArJgieZC
	v8nhs/htjvs7eZRvWavqy5/d+gCIPGgqxFjXNBUzNBSrBJffyqYuB6tGBkrwZW0dDg1ca6cxy83
	sjHWg19ZWMjyADVLE3/bJ8qPl3LcqPxqWan1oWB29oSq5m6krCg5ZE/05k1bNiNK7i3evrDBOaN
	L4vkr60ndbnj/9YVo0N2TuVVvVyfEe4FzSZaqUh6LeFQ8XGIZx1hsdoy/DsPuROtFv/lt5nXBBh
	hyiW+ru03lIPzkjqbZuNCjogt5bDa/yRgN8zJOYxz+cDa4vsFeQgC8Kya2izQharhImxu2pa2FO
	CK+92r3c5ZXO9oafXeT9YMTaIW4xqDY9T051QJGZUFfDB3DNp15DZLkdzA0Xt5LJtjKl8P7RR5E
	8SfjLqJjC47JkROOoE5w7p1K4Jv/Mv7/a3aCpYlm8JBIFxjkveV4DeJPYbBVc8WnBS/xOrz8D+/
	JG4otBwVUVrN7VDLhebv+6T+WWLwlEsbK1E+BAPJal7
X-Received: by 2002:a05:690c:4884:b0:8b4:d91e:cb44 with SMTP id 00721157ae682-8b660df8d55mr46264267b3.99.1796704909173;
        Mon, 07 Dec 2026 20:41:49 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d36a34sm54825437b3.11.2026.12.07.20.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:48 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:45 -0800
Message-ID: <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
In-Reply-To: <cover.1796704776.git.chris@chrisdown.name>
References: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] docs: coding-assistants: Tell assistants to search the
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

This would have helped recently with a sched_ext fix [0]. In that case,
the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
fix, and the patch was applied shortly minutes after it was posted.
Unfortunately it then was backed out shortly afterwards because a fix
for the same bug had been on the list since May and was acked in June
[1].

Obviously this isn't really deterministic, but in my tests with a few
existing pending patches that aren't in the tree, this does seem to
cause Claude Code to notice that it is doing work that's already on the
list.

Link: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home [0]
Link: https://lore.kernel.org/r/20260624091648.271891-1-quzicheng@huawei.com [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/process/coding-assistants.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..95ee1d7a1a30 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,15 @@ these steps:
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
+#. Before writing a fix, search the mailing list archives for an earlier
+   report or fix of the same bug. This is important, because patches that were
+   posted but not merged do not show in the git tree. You can use
+   ``lei q -I https://lore.kernel.org/all/`` to search for them, and use
+   ``b4 mbox`` to fetch a thread. Search for the names of the functions
+   involved, and for the first 12 characters of the ID of the commit that
+   introduced the bug (as this is how it is named by the Fixes: tag). If an
+   earlier report or fix exists, stop here and tell the user about it. If the
+   archives could not be searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1

