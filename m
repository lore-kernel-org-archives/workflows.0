Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797588;
	b=dLq3b0EjzUdF0lhrOr4cKs8NS4E5tRovGwpD/nK2jbwckuQ+XirqBGt5dmu2p52rf+4f
	 QOpNW2z/H+YeWmKM1lZZyCV7jHQmgWUTl+1p6jGvaTPq7tnSGfbK35IRmFYEeuHMn6J/1
	 ZeTJKhi/q3RpfxKDOIAUIiBNnLrcGVBw9xMga3SYpkXR/uzOA8KYsXpKQKgktfAr+vkNo
	 aoD4ztzEFMbddPXjiD82bmbRZ7uWwMS6947IE7PUVfunQNCHusoCvOg7ihmTahjN1+APW
	 shFHZcDRFigm+EkhTv17iW79qqQv99/YmwZCCkyfc9o4juZjYT9Vbjiee2afqyLLWgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
	b=kgkd09loaIVzbVswawkVl7dntGa/wNxYdemK3qp3vsNtqH5GSWIvYD6s6sRw0N9lNYj+
	 9St8EQfzNWHIJv6tzBg5w6SJp6uAQ5RvJCDxYWVmcXXUrBfmzGH/WNn41euVLyCj2xMNV
	 aS8zDnkjcp3EdZgTCXhy07JYxzCwSMyoAMPLKO93QQaKeMdw7lS59K2+n+He2H+WDId+i
	 0pV8aOHrFuGF7gCFOcZtZ8dEf4jN4+eJa3tVPcXc7Loa4msEJydyyBzLQBWC64AQazoeY
	 Bu2Rs0Qa+Y7+VB3dB4ut8pqEbbs1zpxxNpHMYQcENa4xU2bOlm9X2sYytPgsEF0+j+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bCuf+uBg;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CA2606A31D
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 06:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bCuf+uBg
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b502b9b702so7355357b3.3
        for <workflows@vger.kernel.org>; Tue, 08 Dec 2026 22:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797587; x=1797402387; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
        b=bCuf+uBgS+2EM/bpGPoqIvo9dFKdwP4oNnWF+gYRYAU6BYfghGyhMpVPecjdjwStiZ
         6V9c7ZIwdfHH/1x/0eyxT4l9byBhPJBLB45QtmKl5Zu8h31/0rUnHYJMaEy5a+NLrV/H
         vc/LNwFgrh2NlQjN5Bj6e9hzVcAn64IDhzrYA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797587; x=1797402387;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
        b=VWRSAuNchaUNOdypVzzNXdyiJj1Rz9o6015Nz5Zjj7FhOc0ji4jdr9qnnwe6HjHxny
         raoKDXem5SF3mKlmvF6W4O+vYMuhMQ6HaexxHvRbsYaJLVUyTNGK+vC0tmYjPVk/tIrS
         t4mQNQ3EVrM/cuj5wYudI0zWG2DCg3HrlvO26eZRJOEVh6fJdb3L5Vkv3xor4mv2aF2c
         bJMTJsIIzj8lnmT1W55Ja1ttt2Fh7sCbKJ9PdrttckdnvGeknzlzesENOeA3ALWyEzkw
         8V3CsjyK3qv+a/asEk3d81wTKtByUR1IF2Cs8meUTn8tgXOm2gcik6bRyvKp1PfzqiC8
         bcQw==
X-Forwarded-Encrypted: i=1; AL+hErHHmWY+4XbvUxjP13+3IKIZwPpD4MZZCwySNtCGfAojUDWn9IfvPlHRomBuIB98tdlRDba/5iszpq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dC6IofeP4K9yVzBsx+7ufncpI4MgkBnFD9/sj1f/x06ghdJIh
	O4LG87N1JQXueA2nNlX9qiTUzDl+H6sbIzFWeYfLldMdSMbyGCdwLIp0gQWL7D9gOYk=
X-Gm-Gg: AZFdTZfCrDDFzWwSRsaNnF3TG5FlxABRIvGunGibN8HHCDEJUa2lubnyD0hEtl1NAwt
	DxcBCGqt9aJeCExutWkXteOZPHeSNSjmlZfY67iF17s1Njb9X/jdEaMK4UZ6Jz+3r0fUVB2e5Y2
	8gBRRag8F+BZrRnhAOQCJqFcScVSORO12j1JQ+JbZayCjIOqR2X9r3LKd9YnKwY6A+JLktydMUH
	NTC31qPyLEhbXK33zaNv456+qdp4J4JyAHWUyy0+/U1G4PpAvNC26zQHlsVgEVoe0EG1PLlpyI1
	NliRXxCUXz5th+kt+jgvw4tGXMceFLYvKta83kC+/Bc6Ht7IYyvnI3uNYvIod/TVL8n3rIjHsIp
	JnwW5+IOGVHoVche9yw7LeX0uj5MpkvsoWc/ptzVxMw3iFtJ6eQA1Y9k549tx9YtGrDVdUbL407
	TU+J5qhO0ytpgVXI55JoLUR90nfKlAo3OsRxy5v0FrLMXbetLOMGlbALhSDS9m24nOqA2RLhFSc
	s1VriSyDQoyilTh1VNmcsGU80Zf3okPQcCCj5i4Lrvv7SJOE6lUds41tC5Ofs+KiO5c/LZokonE
	s8ZhVV+wvufA/B6pevBy1eZva5oxcpPrzeZB1c4HDY5Hx3s9Xj6HVfUXS6U4gzmQ1/C/eXtYfPJ
	KvIi2lmZXwjUx0fqeK9We11bQ6olk2JwEX4NdtIUTTKSN5oqWv9bHuLhUH0V7QEYCCaSCffdGRX
	yq8aiteZhy6BJKH8dCcPdKRi4M9kTTvyxalSFQ/pHOB00cdXoWWB/86FH6QcuKgnH/hy5bu2XKO
	KurYqZG9KyZgorJebw=
X-Received: by 2002:a05:690e:1909:b0:67d:b8a9:2569 with SMTP id 956f58d0204a3-6802daddb48mr656099d50.86.1796797587044;
        Tue, 08 Dec 2026 22:26:27 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6a3sm910875d50.9.2026.12.08.22.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:25 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:22 -0500
Message-ID: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] docs: coding-assistants: Tell assistants to search the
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

v2:
- Use curl against lore.kernel.org instead of lei, which is unlikely to be
  installed, and document the useful search prefixes (Konstantin).
- Use b4 mbox --minimize to keep the thread small in the model's context,
  with a curl fallback if b4 is missing (Konstantin).
- Fix a typo in the patch 1 commit message.
- Carry Lorenzo's Reviewed-by on both patches. Patch 2 changed quite a lot,
  so Lorenzo, please say if you want to look again.

v1: https://lore.kernel.org/r/cover.1796704776.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 48 +++++++++++++++++----
 1 file changed, 39 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

