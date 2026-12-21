Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869801;
	b=Bo5q/3DV0wENd6mBnxsIQqO0/UIJ0pSBGTcHMd1MkoDE54z7l5TIdipuwuhOSi9/WM7U
	 YsU2hLcXshYkoY7VPKW0wAQqQSB5mvOL3bQOOXMLFGTSHYa6YAXjliQ+f5RYwdBdtEWXr
	 8ZuEyd/QVtLX6dMZMQAg8OjRyd9KLJa0preasdSnRUP91ChMPYWwKlXf26NFEe+KGaO00
	 vtI21R0XP8YxY18VAkAVuF1CTWFr0rYkDmPIZF5Tg2beEkbpaqszd1tZpcvS6N7GSGuZA
	 KUrYzVWMo01d0WYTABAn6Uy2keIlB/6Sb2jQV8t72y3aWc3QlVdtm1N8yXel7+uCGew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AGMf4M8TBZuWoakMEszJ5lbrC4PzvTAzI0ylKK3mTzM=;
	b=oEWtJ7POR6HfOYe0XKdzaphPlP6/wh00ZGGd/g6D71WAuryX9r9KP/rQQDpnluvItRsx
	 QfZLOqyfTnVqr0+Qpbb8nHGDaDXAlV1ePCI0EYeD5oBqKdJxE/x1pGjiDsOMEZBdgb5qL
	 Z3q8Sv6+nc/59lNmKbt6i/5X11134hp6HP4r3j2Irjy6sk2TdJrqu+78crYYg+kUuB4Q/
	 4agGv0b31q6dJhmYajNVL6SibkVqDcFOefDIGW7UEZnxPoN5K40fcbmJVNu8gSBpjeQlF
	 SZwVLMARl0OEnvLyyaMYqtU9aGkvX60zQubXRFBvkCx6vQASifUtwcjgF42H8plk8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLiq4Ti+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B4C606A31A;
	Mon, 21 Dec 2026 16:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLiq4Ti+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E6E61F000DA;
	Mon, 21 Dec 2026 16:16:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869801;
	bh=AGMf4M8TBZuWoakMEszJ5lbrC4PzvTAzI0ylKK3mTzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nLiq4Ti+rXFrb1svA1Q1WQn2m9JUa52ueKGUioLgrpLtUgJfyD8OPCKYiP2SBEnN7
	 1wWTLsQI5ZtRdoE/ftnRNj+OTpiq8V1mq4s7L3Ca5F2BR1oz5orV9z6XVnG4RlYnSN
	 Uuv7sbI9dFSnU+fRfLXJxZhiskXqm/36SehE5M858ZkVN5ABrSWs0jEIQWrOkEPFLh
	 SJ+5hAv7n6td8xI0p9yL8/NsY94eapDPdLsoIXO0VqUPO8W3+zu0qYP4C5dhFzhd5k
	 veikB0Aq4kAYB4LmCYw7kTgN46JtgtNxE3tN1AJfxh841ZlFVOCqZnxPg6rt6kyVYX
	 dLtukvWlHpOeQ==
From: Sasha Levin <sashal@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	workflows@vger.kernel.org,
	ksummit@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Leon Romanovsky <leon@kernel.org>,
	Konstantin Ryabitsev <konstantin@linuxfoundation.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Kees Cook <kees@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Dan Carpenter <error27@gmail.com>,
	Miguel Ojeda <ojeda@kernel.org>,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>,
	Julia Lawall <julia.lawall@inria.fr>,
	SJ Park <sj@kernel.org>,
	Bradley Morgan <brads@mainlining.org>
Subject: Re: [GIT PULL] Agent skills for v7.5
Date: Mon, 21 Dec 2026 11:16:36 -0500
Message-ID: <20261221161636.412642-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220144952.7355ed03@kernel.org>
References: <20261211042531.621264-1-sashal@kernel.org> <20261220144952.7355ed03@kernel.org>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 02:49:52PM -0800, Jakub Kicinski wrote:
>Is there any guidance on what should end up in the "skill" files
>and what is the sensitivity to different models here?

Let's try and follow the spec at https://agentskills.io/specification. I've
been trying to make these pointers to our existing docs, and I'd prefer to
stay away from per-model things.

>The first two things you're adding (fixes and stable) most models
>get right (or should I say on a quick read on what you're adding
>I don't think it will make much difference in cases they get wrong).

I've actually been surprised at how terrible Fable 5.2 is at stable tagging
just this week.

>For code review (sashiko, review prompts) we seem to periodically
>revisit the topic of models getting better and the written down
>instructions becoming noise / waste of input tokens.

Yup, I think this will keep evolving quickly.

>Is it reasonable to have some benchmarks to check which content
>matters and whether it still matters as training ingests
>all our rants?

I was thinking about setting up some sort of a benchmark for kernel work,
similar to SWE-bench. I'm curious what other folks are thinking about it.

--
Thanks,
Sasha
